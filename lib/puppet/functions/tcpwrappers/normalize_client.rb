Puppet::Functions.create_function(:'tcpwrappers::normalize_client') do
  dispatch :normalize_client do
    param 'String', :client
  end

  def normalize_client(client)
    case client
    # Preserve existing /8 shorthand behavior.
    when %r{\A(\d+\.)(\d+\.\d+\.\d+/(8|255\.0\.0\.0))?\z}
      Regexp.last_match(1)

    # Preserve existing /16 shorthand behavior.
    when %r{\A(\d+\.\d+\.)(\d+\.\d+/(16|255\.255\.0\.0))?\z}
      Regexp.last_match(1)

    # Preserve /32 as a single host address.
    when %r{\A(\d+\.\d+\.\d+\.\d+)(/(32|255\.255\.255\.255))?\z}
      Regexp.last_match(1)

    # Normalize CIDR networks to network address/dotted netmask.
    when %r{\A(\d+\.\d+\.\d+\.\d+)/(\d+)\z}
      ip = IPAddr.new(Regexp.last_match(1))
      masklen = Integer(Regexp.last_match(2))

      raise Puppet::Error, "Invalid prefix length: #{masklen}" unless (0..32).cover?(masklen)

      network = ip.mask(masklen)
      netmask = IPAddr.new('255.255.255.255').mask(masklen)

      "#{network}/#{netmask}"

    when %r{\A(\d+\.\d+\.\d+\.)(\d+/(24|255\.255\.255\.0))?\z}
      Regexp.last_match(1)

    when %r{\A\.?[a-z\d_.]+\z},
         %r{\A/[^ \n\t,:#]+\z},
         'ALL', 'LOCAL', 'PARANOID'
      client

    else
      raise Puppet::Error,
            "tcpwrappers::normalize_client: invalid specification: #{client}"
    end
  end
end
