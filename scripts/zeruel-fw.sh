#!/bin/sh
# Soal 19 - Zeruel menolak semua lalu lintas dengan Armisael (tetangga satu switch)
set -e
command -v iptables >/dev/null 2>&1 || apk add --no-cache iptables
ARMISAEL=192.217.4.83
iptables -N BLOCK_ARMISAEL 2>/dev/null || true
iptables -F BLOCK_ARMISAEL
iptables -A BLOCK_ARMISAEL -s $ARMISAEL -j DROP
iptables -A BLOCK_ARMISAEL -d $ARMISAEL -j DROP
for c in INPUT OUTPUT; do
  iptables -C $c -j BLOCK_ARMISAEL 2>/dev/null || iptables -I $c 1 -j BLOCK_ARMISAEL
done
iptables -S
