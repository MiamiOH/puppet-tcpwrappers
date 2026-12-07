# Define tcpwrappers::allow
#
# Adds or removes an allow rule in /etc/hosts.allow.
#
# @param client
#   Client hostname, IP address, or client pattern. Defaults to the resource title.
# @param daemon
#   Service daemon name to which the rule applies. Defaults to ALL.
# @param ensure
#   Whether the rule should be present or absent. Defaults to present.
# @param except
#   Optional client exception pattern for the rule.

define tcpwrappers::allow (
  String                   $client = $title,
  String                   $daemon = 'ALL',
  Pattern[absent, present] $ensure = present,
  Optional[String]         $except = undef
) {
  tcpwrappers::entry { $name:
    ensure => $ensure,
    type   => 'allow',
    daemon => $daemon,
    client => $client,
    except => $except,
  }
}
