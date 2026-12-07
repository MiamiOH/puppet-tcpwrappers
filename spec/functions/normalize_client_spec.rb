require 'spec_helper'

describe 'tcpwrappers::normalize_client' do
  it { is_expected.to run.with_params('192.0.2.17/24').and_return('192.0.2.0/255.255.255.0') }
  it { is_expected.to run.with_params('10.1.2.3/8').and_return('10.') }
  it { is_expected.to run.with_params('192.0.2.3/16').and_return('192.0.') }
  it { is_expected.to run.with_params('192.0.2.3/32').and_return('192.0.2.3') }
  it { is_expected.to run.with_params('ALL').and_return('ALL') }
  it { is_expected.to run.with_params('example.com').and_return('example.com') }
  it { is_expected.to run.with_params('.example.com').and_return('.example.com') }
  it { is_expected.to run.with_params('/etc/hosts.deny.inc').and_return('/etc/hosts.deny.inc') }
  it { is_expected.to run.with_params('not a valid client').and_raise_error(Puppet::Error) }
end
