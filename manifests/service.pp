# private class, do not use directly
# takes care about the service

class sane::service (
  $service_name,
  $start_dbus,
  $start_avahi,
) {
  service { $service_name:
    ensure => 'running',
    enable => true,
  }

  if $start_dbus {
    service { 'messagebus':
      ensure => 'running',
      enable => true,
    }
  }

  if $start_avahi {
    service { 'avahi-daemon':
      ensure => 'running',
      enable => true,
    }
  }
}
