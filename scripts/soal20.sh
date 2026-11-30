#!/bin/sh
# Soal 20 - uji kebakaran: simpan -> hapus semua -> pulihkan (2x) -> bandingkan jumlah baris
# Pemakaian: sh /root/soal20.sh <nama>   (contoh: gendo, shigeru, tokyo3-core)
N=${1:?pakai: sh /root/soal20.sh <nama>}
RULES=/root/$N.rules
ROUTES=/root/$N.sh

count() { printf '%s filter=%s nat=%s route=%s\n' "$1" \
  "$(iptables -S | wc -l)" "$(iptables -t nat -S | wc -l)" "$(ip -4 route | wc -l)"; }

wipe() {
  for t in filter nat; do iptables -t $t -F; iptables -t $t -X; done
  iptables -P INPUT ACCEPT; iptables -P FORWARD ACCEPT; iptables -P OUTPUT ACCEPT
  # hapus rute buatan sendiri (lewat 192.217.x.x); rute kernel & DHCP NAT1 tidak disentuh
  ip -4 route show | grep ' via 192\.217\.' | while read -r r; do ip route del $r; done
}

restore() {
  iptables-restore < "$RULES"
  sh "$ROUTES" >/dev/null 2>&1
}

iptables-save > "$RULES"
echo "== disimpan ke $RULES"; count AWAL
wipe;    count "SETELAH-HAPUS"
restore; count "PULIH-1"
wipe;    restore; count "PULIH-2"
