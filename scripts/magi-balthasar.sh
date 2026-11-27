#!/bin/sh
GEOFRONT_FIXED_ROLE=magi-balthasar
#!/bin/sh
# Operation Geofront - K12. Jalankan dari console GNS3 sebagai root.
set -eu
export LC_ALL=C DEBIAN_FRONTEND=noninteractive
[ "$(id -u)" = 0 ] || { echo 'Jalankan sebagai root.'; exit 1; }
role=${GEOFRONT_FIXED_ROLE:-${1:-}}
if [ -n "${GEOFRONT_FIXED_ROLE:-}" ]; then action=${1:-boot}; else action=${2:-boot}; fi
PREFIX=192.217.0.0/16
CAGE=192.217.4.64/29
kind=; label=; addresses=; route_specs=; peers=; gateway=; lan_if=eth0; up_if=; wan_if=
case "$role" in
    gendo)
        kind=router; label=Gendo
        lan_if=eth7; up_if=; wan_if=eth8
        addresses='eth7=192.217.4.105/30 eth0=192.217.4.109/30 eth1=192.217.4.113/30 eth2=192.217.4.117/30 eth3=192.217.4.121/30 eth4=192.217.4.125/30 eth5=192.217.4.129/30 eth6=192.217.4.133/30'
        route_specs='192.217.0.0/23,192.217.4.110,eth0
            192.217.3.0/25,192.217.4.110,eth0
            192.217.4.0/27,192.217.4.110,eth0
            192.217.4.32/28,192.217.4.110,eth0
            192.217.4.136/29,192.217.4.110,eth0
            192.217.4.144/30,192.217.4.110,eth0
            192.217.2.0/24,192.217.4.114,eth1
            192.217.3.224/27,192.217.4.114,eth1
            192.217.4.148/30,192.217.4.114,eth1
            192.217.3.128/26,192.217.4.118,eth2
            192.217.4.48/29,192.217.4.118,eth2
            192.217.4.96/30,192.217.4.118,eth2
            192.217.4.152/29,192.217.4.118,eth2
            192.217.4.100/30,192.217.4.122,eth3
            192.217.4.64/29,192.217.4.126,eth4
            192.217.4.80/28,192.217.4.130,eth5
            192.217.4.160/30,192.217.4.130,eth5
            192.217.3.192/27,192.217.4.134,eth6
            192.217.4.56/29,192.217.4.134,eth6
            192.217.4.72/29,192.217.4.134,eth6
            192.217.4.164/30,192.217.4.134,eth6
            192.217.4.168/30,192.217.4.134,eth6'
        peers='eth0=192.217.4.110 eth1=192.217.4.114 eth2=192.217.4.118 eth3=192.217.4.122 eth4=192.217.4.126 eth5=192.217.4.130 eth6=192.217.4.134'
        ;;
    yui)
        kind=router; label=Yui
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.3.1/25 eth0=192.217.4.110/30 eth3=192.217.4.137/30 eth2=192.217.4.141/30 eth4=192.217.4.145/30'
        route_specs='default,192.217.4.109,eth0
            192.217.0.0/23,192.217.4.138,eth3
            192.217.4.32/28,192.217.4.142,eth2
            192.217.4.0/27,192.217.4.146,eth4'
        peers='eth0=192.217.4.109 eth3=192.217.4.138 eth2=192.217.4.142 eth4=192.217.4.146'
        ;;
    hikari)
        kind=router; label=Hikari
        lan_if=eth2; up_if=eth0; wan_if=
        addresses='eth2=192.217.2.1/24 eth0=192.217.4.114/30 eth1=192.217.4.149/30'
        route_specs='default,192.217.4.113,eth0
            192.217.3.224/27,192.217.4.150,eth1'
        peers='eth0=192.217.4.113 eth1=192.217.4.150'
        ;;
    asuka)
        kind=router; label=Asuka
        lan_if=eth3; up_if=eth0; wan_if=
        addresses='eth3=192.217.4.97/30 eth0=192.217.4.118/30 eth1=192.217.4.153/30 eth2=192.217.4.157/30'
        route_specs='default,192.217.4.117,eth0
            192.217.3.128/26,192.217.4.154,eth1
            192.217.4.48/29,192.217.4.158,eth2'
        peers='eth0=192.217.4.117 eth1=192.217.4.154 eth2=192.217.4.158'
        ;;
    kaji)
        kind=router; label=Kaji
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.4.101/30 eth0=192.217.4.122/30'
        route_specs='default,192.217.4.121,eth0'
        peers='eth0=192.217.4.121'
        ;;
    misato)
        kind=router; label=Misato
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.4.65/29 eth0=192.217.4.126/30'
        route_specs='default,192.217.4.125,eth0'
        peers='eth0=192.217.4.125'
        ;;
    shigeru)
        kind=router; label=Shigeru
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.4.81/29 eth0=192.217.4.130/30 eth2=192.217.4.161/30'
        route_specs='default,192.217.4.129,eth0
            192.217.4.88/29,192.217.4.162,eth2'
        peers='eth0=192.217.4.129 eth2=192.217.4.162'
        ;;
    fuyutsuki)
        kind=router; label=Fuyutsuki
        lan_if=eth3; up_if=eth0; wan_if=
        addresses='eth3=192.217.4.57/29 eth0=192.217.4.134/30 eth2=192.217.4.165/30 eth1=192.217.4.169/30'
        route_specs='default,192.217.4.133,eth0
            192.217.3.192/27,192.217.4.166,eth2
            192.217.4.72/29,192.217.4.170,eth1'
        peers='eth0=192.217.4.133 eth2=192.217.4.166 eth1=192.217.4.170'
        ;;
    rei)
        kind=router; label=Rei
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.0.1/23 eth0=192.217.4.138/30'
        route_specs='default,192.217.4.137,eth0'
        peers='eth0=192.217.4.137'
        ;;
    mari)
        kind=router; label=Mari
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.4.33/28 eth0=192.217.4.142/30'
        route_specs='default,192.217.4.141,eth0'
        peers='eth0=192.217.4.141'
        ;;
    shinji)
        kind=router; label=Shinji
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.4.1/27 eth0=192.217.4.146/30'
        route_specs='default,192.217.4.145,eth0'
        peers='eth0=192.217.4.145'
        ;;
    kaworu)
        kind=router; label=Kaworu
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.3.225/27 eth0=192.217.4.150/30'
        route_specs='default,192.217.4.149,eth0'
        peers='eth0=192.217.4.149'
        ;;
    kensuke)
        kind=router; label=Kensuke
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.3.129/26 eth0=192.217.4.154/30'
        route_specs='default,192.217.4.153,eth0'
        peers='eth0=192.217.4.153'
        ;;
    ritsuko)
        kind=router; label=Ritsuko
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.4.49/29 eth0=192.217.4.158/30'
        route_specs='default,192.217.4.157,eth0'
        peers='eth0=192.217.4.157'
        ;;
    makoto)
        kind=router; label=Makoto
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.4.89/29 eth0=192.217.4.162/30'
        route_specs='default,192.217.4.161,eth0'
        peers='eth0=192.217.4.161'
        ;;
    maya)
        kind=router; label=Maya
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.3.193/27 eth0=192.217.4.166/30'
        route_specs='default,192.217.4.165,eth0'
        peers='eth0=192.217.4.165'
        ;;
    toji)
        kind=router; label=Toji
        lan_if=eth1; up_if=eth0; wan_if=
        addresses='eth1=192.217.4.73/29 eth0=192.217.4.170/30'
        route_specs='default,192.217.4.169,eth0'
        peers='eth0=192.217.4.169'
        ;;
    quarters) kind=host; label=Quarters; addresses='eth0=192.217.0.2/23'; gateway=192.217.0.1 ;;
    comm-net) kind=host; label=Comm-Net; addresses='eth0=192.217.2.2/24'; gateway=192.217.2.1 ;;
    hangar-crew) kind=host; label=Hangar-Crew; addresses='eth0=192.217.3.2/25'; gateway=192.217.3.1 ;;
    sachiel) kind=host; label=Sachiel; addresses='eth0=192.217.3.130/26'; gateway=192.217.3.129 ;;
    medic-bay) kind=host; label=Medic-Bay; addresses='eth0=192.217.3.194/27'; gateway=192.217.3.193 ;;
    pen-pen) kind=host; label=Pen-Pen; addresses='eth0=192.217.3.195/27'; gateway=192.217.3.193 ;;
    relay-node) kind=host; label=Relay-Node; addresses='eth0=192.217.3.226/27'; gateway=192.217.3.225 ;;
    garden-staff) kind=host; label=Garden-Staff; addresses='eth0=192.217.4.2/27'; gateway=192.217.4.1 ;;
    dock-crew) kind=host; label=Dock-Crew; addresses='eth0=192.217.4.34/28'; gateway=192.217.4.33 ;;
    entry-plug) kind=host; label=Entry-Plug; addresses='eth0=192.217.4.50/29'; gateway=192.217.4.49 ;;
    dummy-plug) kind=host; label=Dummy-Plug; addresses='eth0=192.217.4.51/29'; gateway=192.217.4.49 ;;
    magi-casper) kind=host; label=Magi-Casper; addresses='eth0=192.217.4.58/29'; gateway=192.217.4.57 ;;
    magi-balthasar) kind=host; label=Magi-Balthasar; addresses='eth0=192.217.4.59/29'; gateway=192.217.4.57 ;;
    magi-melchior) kind=host; label=Magi-Melchior; addresses='eth0=192.217.4.60/29'; gateway=192.217.4.57 ;;
    unit-01) kind=host; label=Unit-01; addresses='eth0=192.217.4.66/29'; gateway=192.217.4.65 ;;
    unit-02) kind=host; label=Unit-02; addresses='eth0=192.217.4.67/29'; gateway=192.217.4.65 ;;
    unit-00) kind=host; label=Unit-00; addresses='eth0=192.217.4.68/29'; gateway=192.217.4.65 ;;
    lilith) kind=host; label=Lilith; addresses='eth0=192.217.4.74/29'; gateway=192.217.4.73 ;;
    adam) kind=host; label=Adam; addresses='eth0=192.217.4.75/29'; gateway=192.217.4.73 ;;
    zeruel) kind=host; label=Zeruel; addresses='eth0=192.217.4.82/29'; gateway=192.217.4.81 ;;
    armisael) kind=host; label=Armisael; addresses='eth0=192.217.4.83/29'; gateway=192.217.4.81 ;;
    radar-array) kind=host; label=Radar-Array; addresses='eth0=192.217.4.90/29'; gateway=192.217.4.89 ;;
    archive-vault) kind=host; label=Archive-Vault; addresses='eth0=192.217.4.98/30'; gateway=192.217.4.97 ;;
    spy) kind=host; label=Spy; addresses='eth0=192.217.4.102/30'; gateway=192.217.4.101 ;;
    tokyo3-core) kind=host; label=Tokyo3-Core; addresses='eth0=192.217.4.106/30'; gateway=192.217.4.105 ;;
    *) echo 'Nama node salah. Lihat tabel command pada README.'; exit 1 ;;
esac
if [ -f /root/geofront-role ] && [ "$(cat /root/geofront-role)" != "$role" ]; then
    echo 'STOP: node ini sudah dikonfigurasi dengan peran lain.'; exit 1
fi
mkdir -p /root/bukti-m5 /run /etc/network /etc/sysctl.d
printf '%s\n' "$role" > /root/geofront-role
# Hasil generator berupa script node MANDIRI, termasuk gendo.sh.
# Script node tidak bergantung pada geofront.sh saat dijalankan kembali.
if [ -z "${GEOFRONT_FIXED_ROLE:-}" ]; then
    {
        printf '#!/bin/sh\nGEOFRONT_FIXED_ROLE=%s\n' "$role"
        cat /root/geofront.sh
    } > "/root/$role.sh"
    chmod +x "/root/$role.sh"
fi
stage=$(cat /root/geofront-stage 2>/dev/null || echo 0)
mark_stage() {
    [ "$stage" -ge "$1" ] || { stage=$1; printf '%s\n' "$stage" > /root/geofront-stage; }
}
mask_of() {
    m=$(( (0xFFFFFFFF << (32-$1)) & 0xFFFFFFFF ))
    printf '%s.%s.%s.%s\n' "$(( (m>>24)&255 ))" "$(( (m>>16)&255 ))" "$(( (m>>8)&255 ))" "$(( m&255 ))"
}
dns() {
    printf 'options timeout:2 attempts:1\nnameserver 192.168.122.1\nnameserver 1.1.1.1\nnameserver 8.8.8.8\n' > /etc/resolv.conf
}
wan() {
    ip link show "$wan_if" >/dev/null
    ip link set "$wan_if" up
    if ! ip -4 addr show dev "$wan_if" | grep -q 'inet ' || ! ip -4 route show default | grep -q "dev $wan_if"; then
        if command -v udhcpc >/dev/null 2>&1; then
            udhcpc -i "$wan_if" -n -t 5 -T 2 -p /run/geofront-wan.pid
        elif command -v dhclient >/dev/null 2>&1; then
            dhclient "$wan_if"
        elif command -v ifup >/dev/null 2>&1; then
            ifup --force "$wan_if"
        else
            echo 'DHCP client WAN tidak tersedia. Periksa image Alpinet/Debinet dan NAT1.'; exit 1
        fi
    fi
    ip -4 addr show dev "$wan_if" | grep -q 'inet ' || { echo 'WAN belum mendapat IPv4 DHCP.'; exit 1; }
    ip -4 route show default | grep -q "dev $wan_if" || { echo 'Default route NAT1 belum ada.'; exit 1; }
}
network() {
    # Semua interface diperiksa sebelum alamat diterapkan.
    for spec in $addresses; do ip link show "${spec%%=*}" >/dev/null; done
    printf '%s\n' "$label" > /etc/hostname
    hostname "$label"
    ip link set lo up
    cat > /etc/network/interfaces <<NET_HEAD
auto lo
iface lo inet loopback
NET_HEAD
    if [ "$role" = gendo ]; then
        cat >> /etc/network/interfaces <<WAN_CONFIG

auto $wan_if
iface $wan_if inet dhcp
WAN_CONFIG
        wan
    fi
    for spec in $addresses; do
        dev=${spec%%=*}; cidr=${spec#*=}; addr=${cidr%/*}; length=${cidr#*/}
        cat >> /etc/network/interfaces <<NET_CONFIG

auto $dev
iface $dev inet static
    address $addr
    netmask $(mask_of "$length")
NET_CONFIG
        if [ "$kind" = host ]; then printf '    gateway %s\n' "$gateway" >> /etc/network/interfaces; fi
        ip link set "$dev" up
        ip -4 addr flush dev "$dev" scope global
        ip -4 addr add "$cidr" dev "$dev"
    done
    if [ "$kind" = router ]; then
        printf 'net.ipv4.ip_forward=1\n' > /etc/sysctl.d/99-geofront.conf
        printf '1\n' > /proc/sys/net/ipv4/ip_forward
    else
        ip -4 route replace default via "$gateway" dev eth0
    fi
    dns
}
routes() {
    [ "$kind" = router ] || { echo 'Action routes hanya untuk router.'; exit 1; }
    # Network yang terhubung langsung dibuat kernel; tidak ditambahkan lagi.
    for spec in $route_specs; do
        destination=${spec%%,*}; rest=${spec#*,}; next_hop=${rest%%,*}; dev=${rest#*,}
        ip -4 route replace "$destination" via "$next_hop" dev "$dev" proto static
    done
}
install_packages() {
    dns
    if command -v apt-get >/dev/null 2>&1; then
        apt-get -o Acquire::Retries=3 update
        apt-get -o Acquire::Retries=3 install -y "$@"
    elif command -v apk >/dev/null 2>&1; then
        # Nama paket berasal dari pemanggilan tetap pada script, bukan input jaringan.
        apk_packages=
        for package in "$@"; do
            case "$package" in
                iputils-ping) package=iputils ;;
                conntrack) package=conntrack-tools ;;
                procps) package=procps-ng ;;
                netcat-traditional) package=netcat-openbsd ;;
            esac
            case "$package" in *[!A-Za-z0-9+._-]*|'') echo 'Nama paket tidak valid.'; return 1 ;; esac
            apk_packages="$apk_packages $package"
        done
        # Pemisahan kata disengaja untuk daftar nama paket yang telah diperiksa.
        apk add --no-cache $apk_packages
    else
        echo 'Package manager apt-get/apk tidak tersedia.'; return 1
    fi
}
debug_tools() {
    install_packages iproute2 iputils-ping iptables tcpdump conntrack procps
}
need_nat_tools() {
    missing=0
    for program in iptables iptables-save iptables-restore conntrack tcpdump; do
        command -v "$program" >/dev/null 2>&1 || missing=1
    done
    if [ "$missing" = 1 ]; then
        install_packages iptables conntrack tcpdump
    fi
}
nat() {
    [ "$role" = gendo ] || { echo 'NAT hanya dipasang di Gendo.'; exit 1; }
    need_nat_tools
    # Cadangkan state firewall aktual sesudah alat tersedia, sebelum rule pertama berubah.
    if [ -n "${GF_BACKUP_DIR:-}" ]; then
        case "$GF_BACKUP_DIR" in /root/backup-geofront/*) ;; *) echo 'Path cadangan ditolak.'; exit 1 ;; esac
        mkdir -p "$GF_BACKUP_DIR"
        if [ ! -s "$GF_BACKUP_DIR/iptables.rules" ]; then
            iptables-save > "$GF_BACKUP_DIR/iptables.rules.new"
            mv "$GF_BACKUP_DIR/iptables.rules.new" "$GF_BACKUP_DIR/iptables.rules"
        fi
    fi
    iptables -t nat -C POSTROUTING -s "$PREFIX" -o "$wan_if" -j MASQUERADE 2>/dev/null ||
        iptables -t nat -A POSTROUTING -s "$PREFIX" -o "$wan_if" -j MASQUERADE
}
firewall() {
    [ "$role" = gendo ] || { echo 'Firewall soal 5 hanya di Gendo.'; exit 1; }
    nat
    iptables -N GF_INPUT 2>/dev/null || true
    iptables -N GF_FORWARD 2>/dev/null || true
    iptables -F GF_INPUT
    iptables -F GF_FORWARD
    iptables -A GF_INPUT -i lo -j ACCEPT
    iptables -A GF_INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
    iptables -A GF_INPUT -i "$wan_if" -p udp --sport 67 --dport 68 -j ACCEPT
    iptables -A GF_FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
    for spec in $addresses; do
        dev=${spec%%=*}
        iptables -A GF_INPUT -i "$dev" -s "$PREFIX" -j ACCEPT
        iptables -A GF_FORWARD -i "$dev" -o "$wan_if" -s "$PREFIX" ! -d "$PREFIX" -j ACCEPT
        iptables -A GF_FORWARD -i "$dev" ! -o "$wan_if" -s "$PREFIX" -d "$PREFIX" -j ACCEPT
    done
    iptables -A GF_INPUT -j DROP
    iptables -A GF_FORWARD -j DROP
    while iptables -D INPUT -j GF_INPUT 2>/dev/null; do :; done
    while iptables -D FORWARD -j GF_FORWARD 2>/dev/null; do :; done
    iptables -I INPUT 1 -j GF_INPUT
    iptables -I FORWARD 1 -j GF_FORWARD
    iptables -P INPUT DROP
    iptables -P FORWARD DROP
    iptables -P OUTPUT ACCEPT
}
select_listener_nc() {
    # BusyBox nc tanpa -q tidak dipakai sebagai listener dengan opsi varian lain.
    for candidate in nc.traditional nc.openbsd nc; do
        binary=$(command -v "$candidate" 2>/dev/null) || continue
        help=$("$binary" -h 2>&1 || true)
        if printf '%s\n' "$help" | grep -q -- '-q'; then
            printf '%s\n' "$binary"
            return 0
        fi
    done
    return 1
}
client_tools() {
    if ! select_listener_nc >/dev/null; then install_packages netcat-traditional; fi
    select_listener_nc >/dev/null || { echo 'Client nc yang mendukung -q belum tersedia.'; exit 1; }
}
stop_owned_listener() {
    pidfile=/root/listeners/$role-$port.pid
    [ -f "$pidfile" ] || return 0
    owner_pid=$(cat "$pidfile")
    case "$owner_pid" in *[!0-9]*|'') return 0 ;; esac
    [ "$owner_pid" -gt 1 ] && kill -0 "$owner_pid" 2>/dev/null || return 0
    owner_cmd=$(tr '\000' ' ' < "/proc/$owner_pid/cmdline" 2>/dev/null || true)
    # Supervisor lama bisa masih memakai OpenBSD ketika paket traditional baru dipasang.
    # Hanya terima binary nc yang memang ditemukan di PATH, role/port/mode harus cocok.
    owned_binary=
    for candidate in nc.traditional nc.openbsd nc; do
        candidate_binary=$(command -v "$candidate" 2>/dev/null) || continue
        case "$owner_cmd" in
            *"/root/geofront-listener.sh $role $port $mode $candidate_binary "*) owned_binary=$candidate_binary; break ;;
        esac
    done
    [ -n "$owned_binary" ] || { echo 'PID file bukan supervisor role/port ini; tidak dihentikan.'; exit 1; }
    owned_children=
    for child_pid in $(cat "/proc/$owner_pid/task/$owner_pid/children" 2>/dev/null || true); do
        case "$child_pid" in *[!0-9]*|'') continue ;; esac
        child_cmd=$(tr '\000' ' ' < "/proc/$child_pid/cmdline" 2>/dev/null || true)
        case "$child_cmd" in "$owned_binary -l -p $port "*) owned_children="$owned_children $child_pid" ;; esac
    done
    printf 'STOP OWNED supervisor=%s role=%s port=%s\n' "$owner_pid" "$role" "$port" >> "/root/listeners/$role-$port.supervisor.log"
    kill -TERM "$owner_pid" 2>/dev/null || true
    for child_pid in $owned_children; do
        child_cmd=$(tr '\000' ' ' < "/proc/$child_pid/cmdline" 2>/dev/null || true)
        case "$child_cmd" in "$owned_binary -l -p $port "*) kill -TERM "$child_pid" 2>/dev/null || true ;; esac
    done
    sleep 0.2
}
services() {
    case "$role" in
        magi-casper|magi-melchior) ports=5000 ;;
        magi-balthasar) ports='5000 5001' ;;
        pen-pen) ports=80 ;;
        tokyo3-core) ports='80 8080' ;;
        *) echo 'Tidak ada listener soal 7-8 untuk node ini.'; exit 1 ;;
    esac
    case "$role" in
        magi-casper|magi-balthasar|magi-melchior)
            command -v apt-get >/dev/null 2>&1 || { echo 'Penyesuaian khusus MAGI Debinet; tidak mengganti image.'; exit 1; }
            if ! dpkg-query -W -f='${Status}\n' iptables netcat-traditional iproute2 2>/dev/null | awk '
                $0 != "install ok installed" {bad=1} END {exit (bad || NR != 3)}'; then
                install_packages iptables netcat-traditional iproute2
            fi
            dpkg-query -W -f='${binary:Package}: ${Status}\n' iptables netcat-traditional iproute2
            nc_binary=$(command -v nc.traditional) || { echo 'nc.traditional belum tersedia.'; exit 1; }
            ;;
        *)
            if ! select_listener_nc >/dev/null || ! command -v iptables >/dev/null 2>&1 || ! command -v ss >/dev/null 2>&1; then
                install_packages iptables netcat-traditional iproute2
            fi
            nc_binary=$(select_listener_nc) || exit 1
            ;;
    esac
    mkdir -p /root/listeners
    # Restart hanya supervisor milik role/port ini beserta child nc yang cocok.
    for port in $ports; do
        mode=message; [ "$port" != 80 ] || mode=welcome; [ "$port" != 8080 ] || mode=special
        stop_owned_listener
    done
    cat > /root/geofront-listener.sh <<'LISTENER'
#!/bin/sh
role=$1; port=$2; mode=$3; nc_binary=$4
child_pid=
cleanup() {
    [ -z "$child_pid" ] || kill -TERM "$child_pid" 2>/dev/null || true
    exit 0
}
trap cleanup TERM INT
case "$mode" in
    welcome) printf 'Welcome to %s\n' "$(hostname)" > "/root/listeners/$role-$port.banner.txt" ;;
    special) printf 'syifa imutz\n' > "/root/listeners/$role-$port.banner.txt" ;;
esac
while :; do
    case "$mode" in
        message)
            # -q negatif tidak mengirim FIN hanya karena stdin /dev/null EOF.
            "$nc_binary" -l -p "$port" -q -1 < /dev/null \
                >> "/root/listeners/$role-$port.received.log" 2>> "/root/listeners/$role-$port.error.log" &
            ;;
        welcome|special)
            "$nc_binary" -l -p "$port" -q 1 < "/root/listeners/$role-$port.banner.txt" \
                >> "/root/listeners/$role-$port.received.log" 2>> "/root/listeners/$role-$port.error.log" &
            ;;
    esac
    child_pid=$!
    printf '%s\n' "$child_pid" > "/root/listeners/$role-$port.child.pid"
    wait "$child_pid" || true
    child_pid=
    sleep 0.2
done
LISTENER
    chmod +x /root/geofront-listener.sh
    for port in $ports; do
        mode=message; [ "$port" != 80 ] || mode=welcome; [ "$port" != 8080 ] || mode=special
        pidfile=/root/listeners/$role-$port.pid
        nohup /bin/sh /root/geofront-listener.sh "$role" "$port" "$mode" "$nc_binary" r5 \
            >> "/root/listeners/$role-$port.supervisor.log" 2>&1 < /dev/null &
        printf '%s\n' "$!" > "$pidfile"
        ready=0; attempt=0
        while [ "$attempt" -lt 50 ]; do
            child_pid=$(cat "/root/listeners/$role-$port.child.pid" 2>/dev/null || true)
            case "$child_pid" in *[!0-9]*|'') child_pid=0 ;; esac
            if [ "$child_pid" -gt 1 ] && ss -H -ltnp "sport = :$port" | grep -Fq "pid=$child_pid,"; then ready=1; break; fi
            attempt=$((attempt+1)); sleep 0.1
        done
        if [ "$ready" != 1 ]; then
            echo "Listener milik $role pada port $port belum siap."
            tail -n 10 "/root/listeners/$role-$port.error.log" 2>/dev/null || true
            stop_owned_listener
            exit 1
        fi
    done
    ss -ltnp
}
clear_cage_conntrack() {
    # Hanya aliran Cage/hasil SNAT salah; koneksi cabang lain tidak dihapus.
    for source in 192.217.4.66 192.217.4.67 192.217.4.68 172.31.99.1; do
        conntrack -D -s "$source" 2>/dev/null || true
    done
}
repair_routing() {
    [ "$role" = shigeru ] || { echo 'Repair routing hanya di Shigeru.'; exit 1; }
    # Hapus policy routing sabotase dahulu, kemudian rute dan forwarding.
    while ip -4 rule del iif "$lan_if" lookup 100 priority 90 2>/dev/null; do :; done
    ip -4 route flush table 100 2>/dev/null || true
    ip -4 route del blackhole 192.217.4.72/29 2>/dev/null || true
    routes
    printf '1\n' > /proc/sys/net/ipv4/ip_forward
    ip -4 route flush cache
    printf 'net.ipv4.ip_forward=1\n' > /etc/sysctl.d/99-geofront.conf
}
repair_nat() {
    need_nat_tools
    case "$role" in
        misato)
            while iptables -t nat -D POSTROUTING -s "$CAGE" ! -d "$PREFIX" \
                -o "$up_if" -j SNAT --to-source 172.31.99.1 2>/dev/null; do :; done
            ;;
        gendo)
            while iptables -t nat -D POSTROUTING -s "$CAGE" -o "$wan_if" -j RETURN 2>/dev/null; do :; done
            nat
            ;;
        *) echo 'Repair NAT hanya di Misato/Gendo.'; exit 1 ;;
    esac
    clear_cage_conntrack
}
check() {
    date -Iseconds
    hostname
    ip -br -4 addr 2>/dev/null || ip -4 addr
    ip -4 route
    if [ "$kind" = router ]; then
        printf 'ip_forward='; cat /proc/sys/net/ipv4/ip_forward
        for spec in $peers; do
            dev=${spec%%=*}; address=${spec#*=}
            echo "CHECK LINK: $dev -> $address"
            ping -c 2 -W 2 -I "$dev" "$address"
        done
    else
        ping -c 3 -W 2 "$gateway"
    fi
}
case "$action" in
    network) network; if [ "$kind" = router ]; then mark_stage 2; else mark_stage 6; fi ;;
    routes) [ "$stage" -ge 2 ] || { echo 'Kerjakan network dahulu.'; exit 1; }; routes; mark_stage 3 ;;
    nat) [ "$stage" -ge 3 ] || { echo 'Kerjakan routes dahulu.'; exit 1; }; nat; mark_stage 4 ;;
    firewall) [ "$stage" -ge 4 ] || { echo 'Kerjakan nat dahulu.'; exit 1; }; firewall; mark_stage 5 ;;
    client-tools) [ "$kind" = host ] && [ "$stage" -ge 6 ] || exit 1; client_tools ;;
    client-bin) select_listener_nc ;;
    services) [ "$kind" = host ] && [ "$stage" -ge 6 ] || { echo 'Konfigurasi host nomor 6 dahulu.'; exit 1; }; services; mark_stage 7 ;;
    tools) debug_tools ;;
    repair-routing) repair_routing ;;
    repair-nat) repair_nat ;;
    clear-cage) need_nat_tools; clear_cage_conntrack ;;
    check) check ;;
    boot)
        [ "$stage" -ge 2 ] || { echo 'Belum dikonfigurasi. Ikuti README.'; exit 1; }
        network
        if [ "$kind" = router ] && [ "$stage" -ge 3 ]; then routes; fi
        if [ "$role" = gendo ] && [ "$stage" -ge 4 ]; then nat; fi
        if [ "$role" = gendo ] && [ "$stage" -ge 5 ]; then firewall; fi
        if [ "$kind" = host ] && [ "$stage" -ge 7 ]; then services; fi
        echo "BOOT OK: $label stage=$stage"
        ;;
    *) echo 'Action: network|routes|nat|firewall|services|client-tools|client-bin|tools|repair-routing|repair-nat|clear-cage|check|boot'; exit 1 ;;
esac
