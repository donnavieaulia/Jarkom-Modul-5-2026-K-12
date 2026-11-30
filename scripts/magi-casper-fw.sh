#!/bin/sh
# Magi-Casper firewall - soal 11 (Casper jadi hantu) + soal 12 (perbaikan hardening)
# Hardening tetap: policy INPUT DROP, semua yang tidak diizinkan ditolak.
set -e
command -v iptables >/dev/null 2>&1 || { apt-get update && apt-get install -y iptables; }

# Soal 11 - ping masuk dibuang diam-diam (cuma echo-request, balasan ping tetap boleh)
iptables -N CASPER_GHOST 2>/dev/null || true
iptables -F CASPER_GHOST
iptables -A CASPER_GHOST -p icmp --icmp-type echo-request -j DROP

# Soal 12 - susun ulang INPUT dari nol (idempotent)
iptables -P INPUT DROP
iptables -F INPUT
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT   # balasan (ping, DNS, apt)
iptables -A INPUT -j CASPER_GHOST                                        # ping masuk tetap ditolak
iptables -A INPUT -p tcp --dport 5000 -j ACCEPT                          # layanan MAGI tetap hidup

# OUTPUT bersih: tidak ada blokir DNS
iptables -P OUTPUT ACCEPT
iptables -F OUTPUT

iptables -S
