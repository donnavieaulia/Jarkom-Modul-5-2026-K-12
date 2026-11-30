#!/bin/sh
# Soal 13 - Brankas Balthasar: TCP 5000 & 5001 hanya untuk Casper + semua Pilot
set -e
command -v iptables >/dev/null 2>&1 || { apt-get update && apt-get install -y iptables; }
CASPER=192.217.4.58
PILOTS="192.217.4.66 192.217.4.67 192.217.4.68 192.217.3.130"   # Unit-01, Unit-02, Unit-00, Sachiel
iptables -N BALTH_VAULT 2>/dev/null || true
iptables -F BALTH_VAULT
for ip in $CASPER $PILOTS; do
  iptables -A BALTH_VAULT -s $ip -p tcp -m multiport --dports 5000,5001 -j ACCEPT
done
iptables -A BALTH_VAULT -p tcp -m multiport --dports 5000,5001 -j REJECT --reject-with tcp-reset
iptables -C INPUT -j BALTH_VAULT 2>/dev/null || iptables -I INPUT 1 -j BALTH_VAULT
iptables -S
