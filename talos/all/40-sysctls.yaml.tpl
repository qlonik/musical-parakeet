apiVersion: v1alpha1
kind: SysctlConfig
params:
  fs.inotify.max_user_watches: "1048576" # Watchdog
  fs.inotify.max_user_instances: "8192" # Watchdog
  net.core.rmem_max: "7500000" # Cloudflared | QUIC
  net.core.wmem_max: "7500000" # Cloudflared | QUIC
  net.ipv4.neigh.default.gc_thresh1: "4096" # Prevent ARP cache overflows
  net.ipv4.neigh.default.gc_thresh2: "8192" # Prevent ARP cache overflows
  net.ipv4.neigh.default.gc_thresh3: "16384" # Prevent ARP cache overflows
  net.ipv4.tcp_slow_start_after_idle: "0" # Preserve congestion window after idle
  user.max_user_namespaces: "11255" # User Namespaces
  net.ipv6.conf.all.forwarding: "1" # IPv6 packet forwarding for home-assistant with thread & matter

  # Both accept_ra settings are needed for IPv6 router advertisements for
  # home-assistant with thread & matter. Putting these values on either `all`
  # or `default` namespace does not seem to apply to `bond0` and the underlying
  # interface, requiring us to specify these explicitly for all interfaces.
  # also see https://github.com/siderolabs/talos/issues/3841, https://github.com/siderolabs/talos/issues/12604
  net.ipv6.conf.bond0.accept_ra: "2"
  net.ipv6.conf.bond0.accept_ra_rt_info_max_plen: "64"
{{- range .Node.Data.ifaces }}
  net.ipv6.conf.{{ .name }}.accept_ra: "2"
  net.ipv6.conf.{{ .name }}.accept_ra_rt_info_max_plen: "64"
{{- end }}
