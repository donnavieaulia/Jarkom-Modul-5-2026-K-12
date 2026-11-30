#!/bin/sh
# Soal 14 - Jam kunjungan Pen-Pen (ping & TCP 80). Isi jadwal dalam WIB.
PILOT_START=08:00
PILOT_STOP=16:00
PILOT_DAYS=Mon,Tue,Wed,Thu,Fri
STAF_START=17:00
STAF_STOP=23:00

set -e
command -v iptables >/dev/null 2>&1 || { apt-get update && apt-get install -y iptables; }
PILOTS="192.217.4.66 192.217.4.67 192.217.4.68 192.217.3.130"   # Unit-01, Unit-02, Unit-00, Sachiel
STAF="192.217.4.74 192.217.4.75"                                 # Lilith, Adam
DUMMY="192.217.4.50 192.217.4.51 192.217.4.102"                  # Entry-Plug, Dummy-Plug, Spy

# iptables -m time membaca jam UTC (WIB = UTC+7), jadi jam WIB dikurangi 7
hour() { h=${1%%:*}; h=${h#0}; echo "${h:-0}"; }
to_utc() { printf '%02d:%s' $(( ($(hour "$1") + 17) % 24 )) "${1#*:}"; }
# kalau jam mulai WIB < 07:00, di UTC jatuhnya hari sebelumnya
shift_days() {
  out=
  for d in $(echo "$1" | tr ',' ' '); do
    case $d in Mon) p=Sun;; Tue) p=Mon;; Wed) p=Tue;; Thu) p=Wed;; Fri) p=Thu;; Sat) p=Fri;; Sun) p=Sat;; esac
    out=${out:+$out,}$p
  done
  echo "$out"
}
P_START=$(to_utc $PILOT_START); P_STOP=$(to_utc $PILOT_STOP)
S_START=$(to_utc $STAF_START);  S_STOP=$(to_utc $STAF_STOP)
P_DAYS=$PILOT_DAYS
[ "$(hour $PILOT_START)" -lt 7 ] && P_DAYS=$(shift_days $PILOT_DAYS)
P_TIME="-m time --timestart $P_START --timestop $P_STOP --weekdays $P_DAYS"
[ "$(hour $P_START)" -gt "$(hour $P_STOP)" ] && P_TIME="$P_TIME --contiguous"
S_TIME="-m time --timestart $S_START --timestop $S_STOP"
echo "Jadwal UTC -> Pilot $P_START-$P_STOP ($P_DAYS), Staf $S_START-$S_STOP"

iptables -N PENPEN_SCHED 2>/dev/null || true
iptables -F PENPEN_SCHED
for svc in icmp tcp; do
  if [ $svc = icmp ]; then M="-p icmp --icmp-type echo-request"; R="-j REJECT"
  else M="-p tcp --dport 80"; R="-j REJECT --reject-with tcp-reset"; fi
  for ip in $DUMMY;  do iptables -A PENPEN_SCHED -s $ip $M $R; done
  for ip in $PILOTS; do iptables -A PENPEN_SCHED -s $ip $M $P_TIME -j ACCEPT; iptables -A PENPEN_SCHED -s $ip $M $R; done
  for ip in $STAF;   do iptables -A PENPEN_SCHED -s $ip $M $S_TIME -j ACCEPT; iptables -A PENPEN_SCHED -s $ip $M $R; done
done
iptables -C INPUT -j PENPEN_SCHED 2>/dev/null || iptables -I INPUT 1 -j PENPEN_SCHED
iptables -S PENPEN_SCHED
