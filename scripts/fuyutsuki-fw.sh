#!/bin/sh
# Soal 17 - Fuyutsuki diam-diam membelokkan TCP Casper->Zeruel ke Pen-Pen
set -e
command -v conntrack >/dev/null 2>&1 || { if command -v apk >/dev/null; then apk add --no-cache iptables conntrack-tools; else apt-get update && apt-get install -y iptables conntrack; fi; }
CASPER=192.217.4.58
ZERUEL=192.217.4.82
PENPEN=192.217.3.195
iptables -t nat -N MAGI_REDIRECT 2>/dev/null || true
iptables -t nat -F MAGI_REDIRECT
iptables -t nat -A MAGI_REDIRECT -s $CASPER -d $ZERUEL -p tcp -j DNAT --to-destination $PENPEN
iptables -t nat -C PREROUTING -j MAGI_REDIRECT 2>/dev/null || iptables -t nat -I PREROUTING 1 -j MAGI_REDIRECT
iptables -t nat -S
