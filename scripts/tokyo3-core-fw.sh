#!/bin/sh
# Tokyo3-Core firewall - soal 15 (rate limit ping) + soal 16 (log & reject scan Dummy-Plug)
set -e
command -v iptables >/dev/null 2>&1 || { apt-get update && apt-get install -y iptables; }

# Soal 15 - ping masuk max 5/detik, kelebihannya dibuang
iptables -N T3_PINGLIMIT 2>/dev/null || true
iptables -F T3_PINGLIMIT
iptables -A T3_PINGLIMIT -p icmp --icmp-type echo-request -m limit --limit 5/second --limit-burst 5 -j ACCEPT
iptables -A T3_PINGLIMIT -p icmp --icmp-type echo-request -j DROP
iptables -C INPUT -j T3_PINGLIMIT 2>/dev/null || iptables -I INPUT 1 -j T3_PINGLIMIT

# Soal 16 - Dummy-Plug ke port 22/23/3306: catat SCAN-NERV: lalu tolak seketika
DUMMY=192.217.4.51
iptables -N T3_SCAN 2>/dev/null || true
iptables -F T3_SCAN
iptables -A T3_SCAN -s $DUMMY -p tcp -m multiport --dports 22,23,3306 -j LOG --log-prefix "SCAN-NERV: "
iptables -A T3_SCAN -s $DUMMY -p tcp -m multiport --dports 22,23,3306 -j REJECT --reject-with tcp-reset
iptables -C INPUT -j T3_SCAN 2>/dev/null || iptables -I INPUT 1 -j T3_SCAN

iptables -S
