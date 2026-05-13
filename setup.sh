#!/usr/bin/env bash
# One-time setup: creates ~/.openfortivpn/hamkor.conf from the template.
# Run once per machine; never commit the generated file.

set -euo pipefail

CONF_DIR="$HOME/.openfortivpn"
CONF_FILE="$CONF_DIR/hamkor.conf"
TEMPLATE="$(dirname "$0")/hamkor.conf.template"

if [[ -f "$CONF_FILE" ]]; then
  read -rp "Config already exists at $CONF_FILE. Overwrite? [y/N] " ans
  [[ "$ans" =~ ^[Yy]$ ]] || { echo "Aborted."; exit 0; }
fi

mkdir -p "$CONF_DIR"
chmod 700 "$CONF_DIR"

echo "Fill in your VPN credentials (input is hidden where appropriate)."
echo

read -rp  "Host      : " vpn_host
read -rp  "Port      : " vpn_port
read -rp  "Username  : " vpn_user
read -rsp "Password  : " vpn_pass; echo
read -rp  "Trusted cert fingerprint: " vpn_cert

cat > "$CONF_FILE" <<EOF
host = $vpn_host
port = $vpn_port
username = $vpn_user
password = $vpn_pass
trusted-cert = $vpn_cert
set-dns = 0
pppd-use-peerdns = 0
EOF

chmod 600 "$CONF_FILE"
echo "Config written to $CONF_FILE (mode 600)."
echo
echo "Now add the aliases to your shell — see aliases.sh or README.md."
