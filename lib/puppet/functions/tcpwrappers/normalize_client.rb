# frozen_string_literal: true

require 'ipaddr'

# Normalize TCP Wrappers client specifications before they are written to
# hosts.allow or hosts.deny.
Puppet::Functions.create_function(:'tcpwrappers::normalize_client') do
  dispatch :normalize_client do
    param 'String', :client
  end

  def normalize_client(client)
    case client
    when %r{\A(\d+\.)(\d+\.\d+\.\d+/(8|255\.0\.0\.0))?\z}
      Regexp.last_match(1)
    when %r{\A(\d+\.\d+\.)(\d+\.\d+/(16|255\.255\.0\.0))?\z}
      Regexp.last_match(1)
    when %r{\A(\d+\.\d+\.\d+\.)(\d+/(24|255\.255\.255\.0))?\z}
      Regexp.last_match(1)
    when %r{\A(\d+\.\d+\.\d+\.\d+)(/(32|255\.255\.255\.255))?\z}
      Regexp.last_match(1)
    when %r{\A(\d+\.\d+\.\d+\.\d+)/(\d+)\z}
      ip      = Regexp.last_match(1)
      masklen = Regexp.last_match(2)
      ip      = IPAddr.new(ip).mask(masklen).to_s
      netmask = IPAddr.new('255.255.255.255').mask(masklen).to_s
      "#{ip}/#{netmask}"
    when %r{\A\.?[a-z\d_.]+\z}, %r{\A/[^ \n\t,:#]+\z}, 'ALL', 'LOCAL', 'PARANOID'
      client
    else
      raise Puppet::Error, "tcpwrappers::normalize_client: invalid specification: #{client}"
    end
  end
end
