{{- $ifaces := .Node.Data.ifaces | default list -}}
{{- range $i, $iface := $ifaces }}
---
apiVersion: v1alpha1
kind: LinkAliasConfig
name: {{ printf "ethSel%d" $i }}
selector:
  match: glob("{{ $iface.macAddr | lower }}", mac(link.permanent_addr))
{{- end }}
---
apiVersion: v1alpha1
kind: BondConfig
name: bond0
links:
{{- range $i, $iface := $ifaces }}
  - {{ printf "ethSel%d" $i }}
{{- end }}
{{- if gt (len $ifaces) 1 }}
bondMode: 802.3ad
miimon: 100
updelay: 200
downdelay: 200
{{- else }}
bondMode: active-backup
{{- end }}
mtu: {{ .Node.Data.mtu }}
addresses:
  - address: "{{ .Node.IP }}/24"
routes:
  - gateway: "192.168.0.1"
{{- if eq .Node.Role "control-plane" }}
---
apiVersion: v1alpha1
kind: Layer2VIPConfig
link: bond0
name: "192.168.0.79"
{{- end }}
