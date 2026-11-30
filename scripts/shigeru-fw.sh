#!/bin/sh
# Shigeru firewall - soal 18 (gerbang zona Monolith & Radar) + soal 19 (isolasi Armisael)
set -e
command -v iptables >/dev/null 2>&1 || { apt-get update && apt-get install -y iptables; }
WAN_SIDE=eth0                  # sisi Shigeru yang menghadap Gendo (luar zona)
ZONE=192.217.4.80/28           # Monolith (.80/29) + Radar (.88/29) = alamat zona di Shigeru
TERMINAL=192.217.4.56/29       # pengecualian: ping dari subnet Terminal
ARMISAEL=192.217.4.83

# Soal 19 - Armisael diisolasi total
iptables -N ISOLATE_ARMISAEL 2>/dev/null || true
iptables -F ISOLATE_ARMISAEL
iptables -A ISOLATE_ARMISAEL -s $ARMISAEL -j DROP
iptables -A ISOLATE_ARMISAEL -d $ARMISAEL -j DROP

# Soal 18 - yang datang dari arah Gendo cuma boleh balasan + ping dari Terminal
iptables -N ZONE_GUARD 2>/dev/null || true
iptables -F ZONE_GUARD
iptables -A ZONE_GUARD -m conntrack --ctstate ESTABLISHED,RELATED -j RETURN
iptables -A ZONE_GUARD -s $TERMINAL -p icmp --icmp-type echo-request -j RETURN
iptables -A ZONE_GUARD -j DROP

# pasang ulang jump dengan urutan tetap (idempotent): ISOLATE dulu, baru ZONE_GUARD
for c in INPUT FORWARD OUTPUT; do while iptables -D $c -j ISOLATE_ARMISAEL 2>/dev/null; do :; done; done
while iptables -D FORWARD -i $WAN_SIDE -j ZONE_GUARD 2>/dev/null; do :; done
while iptables -D INPUT -i $WAN_SIDE -d $ZONE -j ZONE_GUARD 2>/dev/null; do :; done
iptables -I FORWARD 1 -i $WAN_SIDE -j ZONE_GUARD
iptables -I INPUT 1 -i $WAN_SIDE -d $ZONE -j ZONE_GUARD
for c in INPUT FORWARD OUTPUT; do iptables -I $c 1 -j ISOLATE_ARMISAEL; done

iptables -S
