# private class, do not use directly
# the parameters that steer this module
class sane::params {
  $packages = [ 'xsane', 'sane-backends', 'sane-airscan', 'avahi', 'dbus' ]
  $service_name = 'saned'
  $enable_hpaio = false
  $start_dbus = true
  $start_avahi = true
}
