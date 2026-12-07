# Define tcpwrappers::deny
#
# Adds or removes a deny rule in /etc/hosts.deny.
#
# @param client
#   Client hostname, IP address, or client pattern. Defaults to the resource title.
# @param daemon
#   Service daemon name to which the rule applies. Defaults to ALL.
# @param ensure
#   Whether the rule should be present or absent. Defaults to present.
# @param except
#   Optional client exception pattern for the rule.

define tcpwrappers::deny (
  String                   $client = $title,
  String                   $daemon = 'ALL',
  Pattern[absent, present] $ensure = present,
  Optional[String]         $except = undef
) {
  tcpwrappers::entry { $name:
    ensure => $ensure,
    type   => 'deny',
    daemon => $daemon,
    client => $client,
    except => $except,
  }
}
