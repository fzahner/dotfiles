#!/usr/bin/env bash
# Print "true" if a VPN interface with a global address (OpenVPN/WireGuard/AnyConnect/etc.) or an NM VPN connection is active
if ip -o addr show scope global | grep -qE '^[0-9]+: (tun|tap|wg|ppp|tailscale|nordlynx|proton|cscotun|gpd)\S*\s' \
   || nmcli -t -f TYPE con show --active 2>/dev/null | grep -qE '^(vpn|wireguard)$'; then
  echo true
else
  echo false
fi
