# openfortivpn aliases — works in bash and zsh.
#
#
# Or copy-paste the lines below directly into your rc file.

alias vpn-up='sudo openfortivpn -c ~/.openfortivpn/forti.conf >/tmp/vpn.log 2>&1 &'
alias vpn-down='sudo pkill -INT openfortivpn'
alias vpn-log='tail -f /tmp/vpn.log'
alias vpn-status='pgrep -a openfortivpn >/dev/null && echo "UP" || echo "DOWN"'
