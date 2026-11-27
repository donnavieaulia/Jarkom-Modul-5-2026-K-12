# Praktikum Modul 5 — Operation Geofront K12

**Kelompok K12 · Prefix `192.217.0.0/16` · Project `K-12-MODUL-5`**

## Anggota Kelompok

| Nama | NRP | Nomor Soal |
| --- | --- | --- |
| Ndaru Satria Tama | 5027251124 | 1–10 |
| Donnavie Aulia | 5027251093 | 11–20 |

## Bagian I — Penyelesaian Soal 1–10

Laporan konfigurasi dan pengujian soal 1–10, meliputi VLSM, pengalamatan IP, routing statis, NAT, firewall, layanan netcat, serta diagnosis dan pemulihan gangguan. Topologi terdiri atas 17 router, 25 host, 17 switch, satu NAT1, dan 59 koneksi. Node **Gendou** menggunakan role script **gendo**.

**Hasil:** konfigurasi dan pengujian selesai; koneksi pulih setelah gangguan routing dan NAT. Paket `iptables` dan `netcat-traditional` terpasang pada ketiga MAGI, empat listener berjalan dengan `nc.traditional`, dan empat pesan dari Lilith berhasil diterima.

Dokumentasi menyertakan **119 SS aktual dan 108 rekaman pengujian**. Lima exit `41` berasal dari pengujian gangguan yang memang diminta pada soal 9 dan 10. Nomor 7 memakai bukti akhir setelah penyesuaian paket. SS adalah tangkapan layar console klien yang menjalankan perintah ke node GNS3; gambar topologi dan pohon IP adalah diagram pendamping.

## Navigasi

- [Nomor 1 — VLSM](#1-vlsm-untuk-17-lan-dan-16-link-antar-router)
- [Nomor 2 — IP dan forwarding](#2-ip-interface-router-dan-ipv4-forwarding)
- [Nomor 3 — Routing statis](#3-routing-statis-dengan-ringkasan-tepat)
- [Nomor 4 — NAT](#4-internet-melalui-nat-dinamis-di-gendo)
- [Nomor 5 — Firewall](#5-firewall-pintu-nat1-pada-gendo)
- [Nomor 6 — IP host permanen](#6-ip-statis-permanen-seluruh-node-non-router)
- [Nomor 7 — MAGI](#7-listener-magi-di-tcp-5000-dan-5001)
- [Nomor 8 — Layanan normal](#8-layanan-normal-pen-pen-dan-tokyo3-core)
- [Nomor 9 — Perbaikan routing](#9-sabotase-routing-shigeru-dan-pemulihan-semua-penyebab)
- [Nomor 10 — Perbaikan NAT](#10-sabotase-nat-cage-pada-misato-dan-gendo)
- [Indeks seluruh bukti dan hasil pengujian](bukti/INDEX.md) · [Panduan upload](UPLOAD-GITHUB.md)

## Topologi dan konfigurasi acuan

![Topologi Geofront K12](assets/topologi-acuan-pengguna.webp)

Terdapat 17 router, 25 host, 17 switch, dan satu NAT1. Router menggunakan Alpinet; host mengikuti image aktual masing-masing. Hanya Gendo `eth8` menerima DHCP dari NAT1. Seluruh alamat internal statis; gateway LAN selalu usable pertama. Kebutuhan VLSM mencakup satu IP gateway, sedangkan satu container mewakili jumlah host logis dalam soal.

[Tabel lengkap 59 koneksi dan port aktual](bukti/asli/ports-aktual.txt) · [Tabel VLSM CSV](VLSM-K12.csv) · [Engine sesi utama](scripts/geofront.sh) · [Engine aktual perbaikan MAGI](scripts/geofront-soal7.sh)

## 1. VLSM untuk 17 LAN dan 16 link antar-router

### Hasil pengujian

Seluruh 33 subnet pada tabel memiliki prefix minimum, tidak saling tumpang tindih, dan berada dalam `192.217.0.0/16`. Gambar pohon adalah diagram perencanaan; SS console pada nomor berikutnya membuktikan penerapan alamat.

### Cara menghitung dan urutan alokasi

Gunakan `2^h - 2 >= jumlah host + gateway`, lalu pilih `h` terkecil dan prefix `32-h`. Semua subnet dialokasikan berurutan dari `192.217.0.0`, kebutuhan terbesar lebih dahulu. Untuk ukuran sama, LAN didahulukan dan urutannya mengikuti tabel soal.

**Contoh Garden:** `14 host + 1 gateway = 15 IP usable`. `/28` hanya menyediakan `2^4-2 = 14`, sehingga tidak cukup. Pilih `/27`, dengan `2^5-2 = 30 usable`; terpakai untuk perhitungan 15 dan sisanya 15. Garden memperoleh `192.217.4.0/27`, gateway `192.217.4.1`, broadcast `192.217.4.31`.

### Tabel 17 LAN

“Terpakai” menghitung kapasitas host logis pada soal ditambah gateway. “Sisa” adalah kapasitas usable dikurangi kebutuhan tersebut. IP container yang benar-benar dipasang di GNS3 dijabarkan pada tabel node di bawah; satu container tidak diberi ratusan alamat IP.

| ID | LAN / gateway router | Network/prefix | Gateway | Broadcast | Terpakai H+GW | Sisa |
| --- | --- | --- | --- | --- | --- | --- |
| A01 | Switch-Quarters / Rei | `192.217.0.0/23` | 192.217.0.1 | 192.217.1.255 | 501 | 9 |
| A02 | Switch-Comm / Hikari | `192.217.2.0/24` | 192.217.2.1 | 192.217.2.255 | 201 | 53 |
| A03 | Switch-Hangar / Yui | `192.217.3.0/25` | 192.217.3.1 | 192.217.3.127 | 101 | 25 |
| A04 | Switch-Bunker / Kensuke | `192.217.3.128/26` | 192.217.3.129 | 192.217.3.191 | 56 | 6 |
| A05 | Switch-Medic / Maya | `192.217.3.192/27` | 192.217.3.193 | 192.217.3.223 | 27 | 3 |
| A06 | Switch-Relay / Kaworu | `192.217.3.224/27` | 192.217.3.225 | 192.217.3.255 | 26 | 4 |
| A07 | Switch-Garden / Shinji | `192.217.4.0/27` | 192.217.4.1 | 192.217.4.31 | 15 | 15 |
| A08 | Switch-Dock / Mari | `192.217.4.32/28` | 192.217.4.33 | 192.217.4.47 | 13 | 1 |
| A09 | Switch-Lab / Ritsuko | `192.217.4.48/29` | 192.217.4.49 | 192.217.4.55 | 6 | 0 |
| A10 | Switch-Terminal / Fuyutsuki | `192.217.4.56/29` | 192.217.4.57 | 192.217.4.63 | 4 | 2 |
| A11 | Switch-Cage / Misato | `192.217.4.64/29` | 192.217.4.65 | 192.217.4.71 | 4 | 2 |
| A12 | Switch-Dogma / Toji | `192.217.4.72/29` | 192.217.4.73 | 192.217.4.79 | 3 | 3 |
| A13 | Switch-Monolith / Shigeru | `192.217.4.80/29` | 192.217.4.81 | 192.217.4.87 | 3 | 3 |
| A14 | Switch-Radar / Makoto | `192.217.4.88/29` | 192.217.4.89 | 192.217.4.95 | 5 | 1 |
| A15 | Switch-Archive / Asuka | `192.217.4.96/30` | 192.217.4.97 | 192.217.4.99 | 2 | 0 |
| A16 | Switch-Intel / Kaji | `192.217.4.100/30` | 192.217.4.101 | 192.217.4.103 | 2 | 0 |
| A17 | Switch-Cmd / Gendo | `192.217.4.104/30` | 192.217.4.105 | 192.217.4.107 | 2 | 0 |

### Tabel 16 link router

Seluruh link memakai `/30` (`255.255.255.252`), memiliki 2 usable, keduanya terpakai, sisa 0. Kolom endpoint induk adalah usable pertama; link point-to-point tidak memerlukan gateway ketiga.

Tabel soal hanya mengurutkan LAN, tidak mengurutkan 16 link. Panduan menetapkan urutan **L01-L16** berikut sebagai tie-break link dan menggunakannya secara konsisten di seluruh konfigurasi.

| ID | Induk / interface / IP | Anak / interface / IP | Network/prefix | Broadcast |
| --- | --- | --- | --- | --- |
| L01 | Gendo `eth0` `192.217.4.109` | Yui `eth0` `192.217.4.110` | `192.217.4.108/30` | 192.217.4.111 |
| L02 | Gendo `eth1` `192.217.4.113` | Hikari `eth0` `192.217.4.114` | `192.217.4.112/30` | 192.217.4.115 |
| L03 | Gendo `eth2` `192.217.4.117` | Asuka `eth0` `192.217.4.118` | `192.217.4.116/30` | 192.217.4.119 |
| L04 | Gendo `eth3` `192.217.4.121` | Kaji `eth0` `192.217.4.122` | `192.217.4.120/30` | 192.217.4.123 |
| L05 | Gendo `eth4` `192.217.4.125` | Misato `eth0` `192.217.4.126` | `192.217.4.124/30` | 192.217.4.127 |
| L06 | Gendo `eth5` `192.217.4.129` | Shigeru `eth0` `192.217.4.130` | `192.217.4.128/30` | 192.217.4.131 |
| L07 | Gendo `eth6` `192.217.4.133` | Fuyutsuki `eth0` `192.217.4.134` | `192.217.4.132/30` | 192.217.4.135 |
| L08 | Yui `eth3` `192.217.4.137` | Rei `eth0` `192.217.4.138` | `192.217.4.136/30` | 192.217.4.139 |
| L09 | Yui `eth2` `192.217.4.141` | Mari `eth0` `192.217.4.142` | `192.217.4.140/30` | 192.217.4.143 |
| L10 | Yui `eth4` `192.217.4.145` | Shinji `eth0` `192.217.4.146` | `192.217.4.144/30` | 192.217.4.147 |
| L11 | Hikari `eth1` `192.217.4.149` | Kaworu `eth0` `192.217.4.150` | `192.217.4.148/30` | 192.217.4.151 |
| L12 | Asuka `eth1` `192.217.4.153` | Kensuke `eth0` `192.217.4.154` | `192.217.4.152/30` | 192.217.4.155 |
| L13 | Asuka `eth2` `192.217.4.157` | Ritsuko `eth0` `192.217.4.158` | `192.217.4.156/30` | 192.217.4.159 |
| L14 | Shigeru `eth2` `192.217.4.161` | Makoto `eth0` `192.217.4.162` | `192.217.4.160/30` | 192.217.4.163 |
| L15 | Fuyutsuki `eth2` `192.217.4.165` | Maya `eth0` `192.217.4.166` | `192.217.4.164/30` | 192.217.4.167 |
| L16 | Fuyutsuki `eth1` `192.217.4.169` | Toji `eth0` `192.217.4.170` | `192.217.4.168/30` | 192.217.4.171 |

Total blok teralokasi: **1.196 alamat** dari `192.217.0.0` sampai `192.217.4.171`. Ini mencakup network dan broadcast tiap subnet, bukan jumlah container. Sisa dari `/16` adalah **64.340 alamat**, mulai `192.217.4.172`; bagian sisa bukan satu CIDR tunggal. Penjumlahan blok: `512+256+128+64+3×32+16+6×8+3×4+16×4 = 1.196`.

### Pohon pembagian IP dan jalur yang dilingkari

![Pohon VLSM K12; lima subnet jalur Dummy-Plug ke Armisael dilingkari merah](assets/pohon-ip-k12.png)

Buka versi **SVG** dalam folder `assets` untuk memperbesar tanpa pecah. Jika hanya mengunduh README, unduh dan ekstrak paket ZIP agar gambar relatif di atas ikut tersedia.

Jalur yang ditandai pada pohon adalah:

`Dummy-Plug -> Ritsuko -> Asuka -> Gendo -> Shigeru -> Armisael`.

Lima subnetnya, berurutan: **A09** `192.217.4.48/29`, **L13** `192.217.4.156/30`, **L03** `192.217.4.116/30`, **L06** `192.217.4.128/30`, dan **A13** `192.217.4.80/29`.

### Seluruh IP container non-router

Urutan IP mengikuti posisi node **kiri ke kanan pada gambar asli di PDF soal**, sesuai glosarium. Pada gambar asli Switch-Medic, **Medic-Bay berada di kiri Pen-Pen**, sehingga Medic-Bay memperoleh `.3.194` dan Pen-Pen `.3.195`. Pemindahan posisi ikon pada screenshot GNS3 tidak mengubah urutan alamat acuan PDF. Nomor port switch juga tidak menentukan urutan IP. Urutan tabel host dipakai untuk tie-break VLSM.

| Console node | IP eth0/prefix | Gateway | Script node |
| --- | --- | --- | --- |
| Quarters | `192.217.0.2/23` | 192.217.0.1 | `/root/quarters.sh` |
| Comm-Net | `192.217.2.2/24` | 192.217.2.1 | `/root/comm-net.sh` |
| Hangar-Crew | `192.217.3.2/25` | 192.217.3.1 | `/root/hangar-crew.sh` |
| Sachiel | `192.217.3.130/26` | 192.217.3.129 | `/root/sachiel.sh` |
| Medic-Bay | `192.217.3.194/27` | 192.217.3.193 | `/root/medic-bay.sh` |
| Pen-Pen | `192.217.3.195/27` | 192.217.3.193 | `/root/pen-pen.sh` |
| Relay-Node | `192.217.3.226/27` | 192.217.3.225 | `/root/relay-node.sh` |
| Garden-Staff | `192.217.4.2/27` | 192.217.4.1 | `/root/garden-staff.sh` |
| Dock-Crew | `192.217.4.34/28` | 192.217.4.33 | `/root/dock-crew.sh` |
| Entry-Plug | `192.217.4.50/29` | 192.217.4.49 | `/root/entry-plug.sh` |
| Dummy-Plug | `192.217.4.51/29` | 192.217.4.49 | `/root/dummy-plug.sh` |
| Magi-Casper | `192.217.4.58/29` | 192.217.4.57 | `/root/magi-casper.sh` |
| Magi-Balthasar | `192.217.4.59/29` | 192.217.4.57 | `/root/magi-balthasar.sh` |
| Magi-Melchior | `192.217.4.60/29` | 192.217.4.57 | `/root/magi-melchior.sh` |
| Unit-01 | `192.217.4.66/29` | 192.217.4.65 | `/root/unit-01.sh` |
| Unit-02 | `192.217.4.67/29` | 192.217.4.65 | `/root/unit-02.sh` |
| Unit-00 | `192.217.4.68/29` | 192.217.4.65 | `/root/unit-00.sh` |
| Lilith | `192.217.4.74/29` | 192.217.4.73 | `/root/lilith.sh` |
| Adam | `192.217.4.75/29` | 192.217.4.73 | `/root/adam.sh` |
| Zeruel | `192.217.4.82/29` | 192.217.4.81 | `/root/zeruel.sh` |
| Armisael | `192.217.4.83/29` | 192.217.4.81 | `/root/armisael.sh` |
| Radar-Array | `192.217.4.90/29` | 192.217.4.89 | `/root/radar-array.sh` |
| Archive-Vault | `192.217.4.98/30` | 192.217.4.97 | `/root/archive-vault.sh` |
| Spy | `192.217.4.102/30` | 192.217.4.101 | `/root/spy.sh` |
| Tokyo3-Core | `192.217.4.106/30` | 192.217.4.105 | `/root/tokyo3-core.sh` |

### Check untuk bukti SS - nomor 1

Masukkan tabel VLSM, gambar pohon IP yang memiliki lima lingkaran merah, dan satu contoh perhitungan Garden ke laporan. File `VLSM-K12.csv` berisi 33 subnet dan netmask untuk disalin ke template spreadsheet dari asisten. Template spreadsheet asli tidak disertakan pada lampiran, sehingga CSV ini tidak mengklaim menggantikan format template tersebut.

## 2. IP interface router dan IPv4 forwarding

### Hasil pengujian

**Hasil aktual:** 17 router menampilkan alamat interface dan `ip_forward=1`. Ping kedua arah pada seluruh 16 link router berhasil; bukti 001–017 memuat 32 pemeriksaan endpoint. WAN Gendo saat sesi ini adalah `eth8 = 192.168.122.79/24` dengan gateway `192.168.122.1`.
```text
eth0             UNKNOWN        192.217.4.109/30 
eth7             UNKNOWN        192.217.4.105/30 
eth8             UNKNOWN        192.168.122.79/24 
default via 192.168.122.1 dev eth8 metric 8805 
192.168.122.0/24 dev eth8 proto kernel scope link src 192.168.122.79 
192.217.4.104/30 dev eth7 proto kernel scope link src 192.217.4.105 
192.217.4.108/30 dev eth0 proto kernel scope link src 192.217.4.109 
ip_forward=1
CHECK LINK: eth0 -> 192.217.4.110
2 packets transmitted, 2 received, 0% packet loss, time 1018ms
CHECK LINK: eth1 -> 192.217.4.114
2 packets transmitted, 2 received, 0% packet loss, time 1022ms
CHECK LINK: eth2 -> 192.217.4.118
2 packets transmitted, 2 received, 0% packet loss, time 1021ms
CHECK LINK: eth3 -> 192.217.4.122
2 packets transmitted, 2 received, 0% packet loss, time 1022ms
CHECK LINK: eth4 -> 192.217.4.126
2 packets transmitted, 2 received, 0% packet loss, time 1022ms
CHECK LINK: eth5 -> 192.217.4.130
2 packets transmitted, 2 received, 0% packet loss, time 1023ms
CHECK LINK: eth6 -> 192.217.4.134
2 packets transmitted, 2 received, 0% packet loss, time 1023ms
```
![Bukti aktual gendo — 001-gendo-02-router-link.txt halaman 1](bukti/ss/001-gendo-02-router-link.txt-p01.png)
[Output lengkap gendo](bukti/teks/001-gendo-02-router-link.txt)
<details>
<summary>Seluruh SS aktual untuk nomor ini</summary>

**001. gendo — `sh /root/gendo.sh check` — exit `0`**

[Output lengkap gendo](bukti/teks/001-gendo-02-router-link.txt)

![Bukti aktual gendo — 001-gendo-02-router-link.txt halaman 1](bukti/ss/001-gendo-02-router-link.txt-p01.png)

![Bukti aktual gendo — 001-gendo-02-router-link.txt halaman 2](bukti/ss/001-gendo-02-router-link.txt-p02.png)

![Bukti aktual gendo — 001-gendo-02-router-link.txt halaman 3](bukti/ss/001-gendo-02-router-link.txt-p03.png)

![Bukti aktual gendo — 001-gendo-02-router-link.txt halaman 4](bukti/ss/001-gendo-02-router-link.txt-p04.png)

**002. yui — `sh /root/yui.sh check` — exit `0`**

[Output lengkap yui](bukti/teks/002-yui-02-router-link.txt)

![Bukti aktual yui — 002-yui-02-router-link.txt halaman 1](bukti/ss/002-yui-02-router-link.txt-p01.png)

![Bukti aktual yui — 002-yui-02-router-link.txt halaman 2](bukti/ss/002-yui-02-router-link.txt-p02.png)

**003. hikari — `sh /root/hikari.sh check` — exit `0`**

[Output lengkap hikari](bukti/teks/003-hikari-02-router-link.txt)

![Bukti aktual hikari — 003-hikari-02-router-link.txt halaman 1](bukti/ss/003-hikari-02-router-link.txt-p01.png)

![Bukti aktual hikari — 003-hikari-02-router-link.txt halaman 2](bukti/ss/003-hikari-02-router-link.txt-p02.png)

**004. asuka — `sh /root/asuka.sh check` — exit `0`**

[Output lengkap asuka](bukti/teks/004-asuka-02-router-link.txt)

![Bukti aktual asuka — 004-asuka-02-router-link.txt halaman 1](bukti/ss/004-asuka-02-router-link.txt-p01.png)

![Bukti aktual asuka — 004-asuka-02-router-link.txt halaman 2](bukti/ss/004-asuka-02-router-link.txt-p02.png)

**005. kaji — `sh /root/kaji.sh check` — exit `0`**

[Output lengkap kaji](bukti/teks/005-kaji-02-router-link.txt)

![Bukti aktual kaji — 005-kaji-02-router-link.txt halaman 1](bukti/ss/005-kaji-02-router-link.txt-p01.png)

**006. misato — `sh /root/misato.sh check` — exit `0`**

[Output lengkap misato](bukti/teks/006-misato-02-router-link.txt)

![Bukti aktual misato — 006-misato-02-router-link.txt halaman 1](bukti/ss/006-misato-02-router-link.txt-p01.png)

**007. shigeru — `sh /root/shigeru.sh check` — exit `0`**

[Output lengkap shigeru](bukti/teks/007-shigeru-02-router-link.txt)

![Bukti aktual shigeru — 007-shigeru-02-router-link.txt halaman 1](bukti/ss/007-shigeru-02-router-link.txt-p01.png)

![Bukti aktual shigeru — 007-shigeru-02-router-link.txt halaman 2](bukti/ss/007-shigeru-02-router-link.txt-p02.png)

**008. fuyutsuki — `sh /root/fuyutsuki.sh check` — exit `0`**

[Output lengkap fuyutsuki](bukti/teks/008-fuyutsuki-02-router-link.txt)

![Bukti aktual fuyutsuki — 008-fuyutsuki-02-router-link.txt halaman 1](bukti/ss/008-fuyutsuki-02-router-link.txt-p01.png)

![Bukti aktual fuyutsuki — 008-fuyutsuki-02-router-link.txt halaman 2](bukti/ss/008-fuyutsuki-02-router-link.txt-p02.png)

**009. rei — `sh /root/rei.sh check` — exit `0`**

[Output lengkap rei](bukti/teks/009-rei-02-router-link.txt)

![Bukti aktual rei — 009-rei-02-router-link.txt halaman 1](bukti/ss/009-rei-02-router-link.txt-p01.png)

**010. mari — `sh /root/mari.sh check` — exit `0`**

[Output lengkap mari](bukti/teks/010-mari-02-router-link.txt)

![Bukti aktual mari — 010-mari-02-router-link.txt halaman 1](bukti/ss/010-mari-02-router-link.txt-p01.png)

**011. shinji — `sh /root/shinji.sh check` — exit `0`**

[Output lengkap shinji](bukti/teks/011-shinji-02-router-link.txt)

![Bukti aktual shinji — 011-shinji-02-router-link.txt halaman 1](bukti/ss/011-shinji-02-router-link.txt-p01.png)

**012. kaworu — `sh /root/kaworu.sh check` — exit `0`**

[Output lengkap kaworu](bukti/teks/012-kaworu-02-router-link.txt)

![Bukti aktual kaworu — 012-kaworu-02-router-link.txt halaman 1](bukti/ss/012-kaworu-02-router-link.txt-p01.png)

**013. kensuke — `sh /root/kensuke.sh check` — exit `0`**

[Output lengkap kensuke](bukti/teks/013-kensuke-02-router-link.txt)

![Bukti aktual kensuke — 013-kensuke-02-router-link.txt halaman 1](bukti/ss/013-kensuke-02-router-link.txt-p01.png)

**014. ritsuko — `sh /root/ritsuko.sh check` — exit `0`**

[Output lengkap ritsuko](bukti/teks/014-ritsuko-02-router-link.txt)

![Bukti aktual ritsuko — 014-ritsuko-02-router-link.txt halaman 1](bukti/ss/014-ritsuko-02-router-link.txt-p01.png)

**015. makoto — `sh /root/makoto.sh check` — exit `0`**

[Output lengkap makoto](bukti/teks/015-makoto-02-router-link.txt)

![Bukti aktual makoto — 015-makoto-02-router-link.txt halaman 1](bukti/ss/015-makoto-02-router-link.txt-p01.png)

**016. maya — `sh /root/maya.sh check` — exit `0`**

[Output lengkap maya](bukti/teks/016-maya-02-router-link.txt)

![Bukti aktual maya — 016-maya-02-router-link.txt halaman 1](bukti/ss/016-maya-02-router-link.txt-p01.png)

**017. toji — `sh /root/toji.sh check` — exit `0`**

[Output lengkap toji](bukti/teks/017-toji-02-router-link.txt)

![Bukti aktual toji — 017-toji-02-router-link.txt halaman 1](bukti/ss/017-toji-02-router-link.txt-p01.png)

</details>


### Pemetaan LAN dan jumlah adapter

Pada **Gendo**, `eth8` menuju NAT1, `eth7` menuju Switch-Cmd, dan `eth0-eth6` menuju Yui, Hikari, Asuka, Kaji, Misato, Shigeru, dan Fuyutsuki, berurutan. Pada **semua router selain Gendo**, `eth0` menuju induknya.

Port LAN tidak selalu bernomor sama: Yui dan Shigeru memakai `eth1`; Hikari memakai `eth2`; Asuka dan Fuyutsuki memakai `eth3`. Sepuluh router daun memakai `eth1`.

| Router | Jumlah adapter | Port LAN / IP | Port ke atas |
| --- | --- | --- | --- |
| Gendo | 9 | `eth7` / `192.217.4.105/30` | `eth8` DHCP -> NAT1 |
| Yui | 5 | `eth1` / `192.217.3.1/25` | `eth0` -> Gendo |
| Hikari | 3 | `eth2` / `192.217.2.1/24` | `eth0` -> Gendo |
| Asuka | 4 | `eth3` / `192.217.4.97/30` | `eth0` -> Gendo |
| Kaji | 2 | `eth1` / `192.217.4.101/30` | `eth0` -> Gendo |
| Misato | 2 | `eth1` / `192.217.4.65/29` | `eth0` -> Gendo |
| Shigeru | 3 | `eth1` / `192.217.4.81/29` | `eth0` -> Gendo |
| Fuyutsuki | 4 | `eth3` / `192.217.4.57/29` | `eth0` -> Gendo |
| Rei | 2 | `eth1` / `192.217.0.1/23` | `eth0` -> Yui |
| Mari | 2 | `eth1` / `192.217.4.33/28` | `eth0` -> Yui |
| Shinji | 2 | `eth1` / `192.217.4.1/27` | `eth0` -> Yui |
| Kaworu | 2 | `eth1` / `192.217.3.225/27` | `eth0` -> Hikari |
| Kensuke | 2 | `eth1` / `192.217.3.129/26` | `eth0` -> Asuka |
| Ritsuko | 2 | `eth1` / `192.217.4.49/29` | `eth0` -> Asuka |
| Makoto | 2 | `eth1` / `192.217.4.89/29` | `eth0` -> Shigeru |
| Maya | 2 | `eth1` / `192.217.3.193/27` | `eth0` -> Fuyutsuki |
| Toji | 2 | `eth1` / `192.217.4.73/29` | `eth0` -> Fuyutsuki |

### Port LAN dan switch yang labelnya tidak seluruhnya terlihat

Fuyutsuki terlihat memakai `eth0` ke Gendo, `eth1` ke Toji, dan `eth2` ke Maya. Dengan 4 adapter, sambungan ke Switch-Terminal memakai **`eth3`**. Hikari memakai `eth0` ke Gendo dan `eth1` ke Kaworu; sambungan ke Switch-Comm memakai **`eth2`**. Router daun memiliki 2 adapter: `eth0` ke induk dan **`eth1` ke switch LAN**.

Untuk switch, pemetaan berikut melengkapi label yang terlihat. Semua container host menggunakan `eth0`. Port switch yang tidak ditampilkan disimpulkan dari port tersisa pada pola screenshot: uplink switch ke router memakai `e0`, dan port host memakai `e1` dan seterusnya. Nomor `eX` adalah port layer 2 dan tidak diberi IP oleh script.

| Switch | Port ke router | Port ke host |
| --- | --- | --- |
| Switch-Quarters | `e0` - Rei `eth1` | `e1` - Quarters `eth0` |
| Switch-Comm | `e0` - Hikari `eth2` | `e1` - Comm-Net `eth0` |
| Switch-Hangar | `e0` - Yui `eth1` | `e1` - Hangar-Crew `eth0` |
| Switch-Bunker | `e0` - Kensuke `eth1` | `e1` - Sachiel `eth0` |
| Switch-Medic | `e0` - Maya `eth1` | `e1` - Medic-Bay `eth0`; `e2` - Pen-Pen `eth0` |
| Switch-Relay | `e0` - Kaworu `eth1` | `e1` - Relay-Node `eth0` |
| Switch-Garden | `e0` - Shinji `eth1` | `e1` - Garden-Staff `eth0` |
| Switch-Dock | `e0` - Mari `eth1` | `e1` - Dock-Crew `eth0` |
| Switch-Lab | `e0` - Ritsuko `eth1` | `e1` - Entry-Plug `eth0`; `e2` - Dummy-Plug `eth0` |
| Switch-Terminal | `e0` - Fuyutsuki `eth3` | `e1` - Magi-Melchior `eth0`; `e2` - Magi-Balthasar `eth0`; `e3` - Magi-Casper `eth0` |
| Switch-Cage | `e0` - Misato `eth1` | `e1` - Unit-01 `eth0`; `e2` - Unit-02 `eth0`; `e3` - Unit-00 `eth0` |
| Switch-Dogma | `e0` - Toji `eth1` | `e1` - Lilith `eth0`; `e2` - Adam `eth0` |
| Switch-Monolith | `e0` - Shigeru `eth1` | `e1` - Zeruel `eth0`; `e2` - Armisael `eth0` |
| Switch-Radar | `e0` - Makoto `eth1` | `e1` - Radar-Array `eth0` |
| Switch-Archive | `e0` - Asuka `eth3` | `e1` - Archive-Vault `eth0` |
| Switch-Intel | `e0` - Kaji `eth1` | `e1` - Spy `eth0` |
| Switch-Cmd | `e0` - Gendo `eth7` | `e1` - Tokyo3-Core `eth0` |

Label yang tersembunyi di gambar tetap perlu dicocokkan saat pemeriksaan link nomor 2. Tabel ini memberi pemetaan lengkap yang dipakai konfigurasi, sekaligus membedakan label yang terlihat dari port yang disimpulkan.

**Gendo memerlukan 9 adapter (`eth0-eth8`)**. Yui memerlukan 5. Fuyutsuki dan Asuka memerlukan 4. Hikari dan Shigeru memerlukan 3. Router lain memerlukan 2. Ethernet switch tidak memerlukan IP untuk soal ini.

### Script konfigurasi yang benar-benar dijalankan

Engine sesi utama tersedia di [scripts/geofront.sh](scripts/geofront.sh). Masing-masing dari 42 file `scripts/<nama>.sh` merupakan salinan mandiri dengan role tetap dan konfigurasi interface aktual; tiga script MAGI telah diperbarui menggunakan [engine sesi align7](scripts/geofront-soal7.sh). Simpan file node yang sesuai sebagai `/root/<nama>.sh`; jalankan hanya tahap yang dibutuhkan. Setiap script dapat dibaca langsung dari folder `scripts` untuk melihat konfigurasi node terkait.

Contoh di console Gendo setelah file disalin:

```sh
sh /root/gendo.sh network
sh /root/gendo.sh routes
```

Bagian konfigurasi berikut mendokumentasikan urutan pengerjaan. Sesi pada laporan sudah selesai; tidak perlu menjalankannya kembali untuk membuka bukti.

### Terapkan IP dan forwarding - semua router

Jalankan **hanya command yang sesuai console yang dibuka**. Kerjakan Gendo dahulu. Pada tahap ini, selain Gendo, router belum diberi default route; itu dikerjakan di nomor 3.

| Console | Command |
| --- | --- |
| Gendo | `sh /root/geofront.sh gendo network` |
| Yui | `sh /root/geofront.sh yui network` |
| Hikari | `sh /root/geofront.sh hikari network` |
| Asuka | `sh /root/geofront.sh asuka network` |
| Kaji | `sh /root/geofront.sh kaji network` |
| Misato | `sh /root/geofront.sh misato network` |
| Shigeru | `sh /root/geofront.sh shigeru network` |
| Fuyutsuki | `sh /root/geofront.sh fuyutsuki network` |
| Rei | `sh /root/geofront.sh rei network` |
| Mari | `sh /root/geofront.sh mari network` |
| Shinji | `sh /root/geofront.sh shinji network` |
| Kaworu | `sh /root/geofront.sh kaworu network` |
| Kensuke | `sh /root/geofront.sh kensuke network` |
| Ritsuko | `sh /root/geofront.sh ritsuko network` |
| Makoto | `sh /root/geofront.sh makoto network` |
| Maya | `sh /root/geofront.sh maya network` |
| Toji | `sh /root/geofront.sh toji network` |

### Check untuk bukti SS - semua router

Setelah seluruh 17 router diberi IP, jalankan blok berikut di **masing-masing router**. Script mengetahui namanya dari konfigurasi yang sudah diterapkan.

```sh
# CONSOLE: SETIAP ROUTER, SETELAH SEMUA ROUTER DIKONFIGURASI
r=$(cat /root/geofront-role)
sh "/root/$r.sh" check 2>&1 | tee /root/bukti-m5/02-router-link.txt
```

**Harus terlihat:** IP sesuai tabel, `ip_forward=1`, dan setiap peer link membalas ping. Karena pemeriksaan dijalankan di kedua endpoint semua link, total **16 link diuji dua arah**. Gendo juga harus memperlihatkan alamat DHCP NAT1 pada eth8. Bila satu link gagal, betulkan kabel/interface sebelum nomor 3. Belum perlu menguji internet dari router cabang.

Pada blok pemeriksaan, baca seluruh hasil ping; pipeline `tee` menyimpan output, tetapi exit code pipeline bukan pengganti memeriksa hasil tiap ping.

## 3. Routing statis dengan ringkasan tepat

### Hasil pengujian

**Hasil aktual:** Armisael berhasil ping Lilith `192.217.4.74`, Sachiel `192.217.3.130`, dan Comm-Net `192.217.2.2`; ketiganya `0% packet loss`.
```text
PING 192.217.4.74
PING 192.217.4.74 (192.217.4.74) 56(84) bytes of data.
3 packets transmitted, 3 received, 0% packet loss, time 2010ms
PING 192.217.3.130
PING 192.217.3.130 (192.217.3.130) 56(84) bytes of data.
3 packets transmitted, 3 received, 0% packet loss, time 2044ms
PING 192.217.2.2
PING 192.217.2.2 (192.217.2.2) 56(84) bytes of data.
3 packets transmitted, 3 received, 0% packet loss, time 2047ms
```
![Bukti aktual armisael — 018-armisael-03-armisael.txt halaman 2](bukti/ss/018-armisael-03-armisael.txt-p02.png)
<details>
<summary>Seluruh SS aktual untuk nomor ini</summary>

**018. armisael — `date; hostname; echo 'PING 192.217.4.74'; ping -c 3 -W 2 192.217.4.74 || exit 41; echo 'PING 192.217.3.130'; ping -c 3 -W 2 192.217.3.130 || exit 41; echo 'PING 192.217.2.2'; ping -c 3 -W 2 192.217.2.2 || exit 41` — exit `0`**

[Output lengkap armisael](bukti/teks/018-armisael-03-armisael.txt)

![Bukti aktual armisael — 018-armisael-03-armisael.txt halaman 1](bukti/ss/018-armisael-03-armisael.txt-p01.png)

![Bukti aktual armisael — 018-armisael-03-armisael.txt halaman 2](bukti/ss/018-armisael-03-armisael.txt-p02.png)

</details>


### Konfigurasi - dari Gendo ke bawah

Setiap router selain Gendo mendapat **satu default route ke induknya**, ditambah rute ke LAN/link yang berada di bawahnya. Router daun cukup memiliki satu default route. Gendo mempertahankan default route hasil DHCP ke NAT1.

Rute untuk subnet yang langsung terhubung sudah dibuat kernel, sehingga tidak ditambahkan sebagai rute statis lagi. Script memakai `ip route replace`, agar pengulangan tidak menambah baris yang sama.

Jalankan command pada tabel secara berurutan.

| Console | Command | Rute statis manual, termasuk default jika non-Gendo |
| --- | --- | --- |
| Gendo | `sh /root/gendo.sh routes` | 22 |
| Yui | `sh /root/yui.sh routes` | 4 |
| Hikari | `sh /root/hikari.sh routes` | 2 |
| Asuka | `sh /root/asuka.sh routes` | 3 |
| Kaji | `sh /root/kaji.sh routes` | 1 |
| Misato | `sh /root/misato.sh routes` | 1 |
| Shigeru | `sh /root/shigeru.sh routes` | 2 |
| Fuyutsuki | `sh /root/fuyutsuki.sh routes` | 3 |
| Rei | `sh /root/rei.sh routes` | 1 |
| Mari | `sh /root/mari.sh routes` | 1 |
| Shinji | `sh /root/shinji.sh routes` | 1 |
| Kaworu | `sh /root/kaworu.sh routes` | 1 |
| Kensuke | `sh /root/kensuke.sh routes` | 1 |
| Ritsuko | `sh /root/ritsuko.sh routes` | 1 |
| Makoto | `sh /root/makoto.sh routes` | 1 |
| Maya | `sh /root/maya.sh routes` | 1 |
| Toji | `sh /root/toji.sh routes` | 1 |

### Ringkasan CIDR yang diterapkan di Gendo

Tiga pasangan berikut memiliki next hop yang sama dan dapat digabung **persis**, tanpa mengambil alamat cabang lain atau ruang kosong.

| Dua subnet asal | Ringkasan | Next hop dari Gendo |
| --- | --- | --- |
| Monolith `192.217.4.80/29` + Radar `192.217.4.88/29` | `192.217.4.80/28` | Shigeru `192.217.4.130` |
| L08 `192.217.4.136/30` + L09 `192.217.4.140/30` | `192.217.4.136/29` | Yui `192.217.4.110` |
| L12 `192.217.4.152/30` + L13 `192.217.4.156/30` | `192.217.4.152/29` | Asuka `192.217.4.118` |

Di Gendo terdapat **22 rute statis ke cabang**, di luar connected routes dan default route NAT1. Dengan alokasi VLSM pada nomor 1, seluruh pasangan lain dengan next hop yang sama sudah diperiksa; tidak ada penggabungan CIDR tepat tambahan. Pada Shigeru, Monolith adalah connected route dan Radar menuju Makoto; ringkasan dua LAN itu dipakai di Gendo, bukan mengganti connected route Shigeru.

### IP sementara untuk node uji nomor 3-5

Salin blok berikut ke **Armisael, Lilith, Sachiel, dan Comm-Net**, satu per satu. Ini belum menyimpan IP permanen. Nomor 6 akan menulis konfigurasi permanen seluruh host, menggunakan alamat yang sama.

```sh
# CONSOLE: ARMISAEL, LILITH, SACHIEL, COMM-NET; MEMBUAT SCRIPT SEMENTARA
cat > /root/m5-temp.sh <<'TEMP_NETWORK'
#!/bin/sh
set -eu
case "$1" in
    armisael) cidr=192.217.4.83/29; gw=192.217.4.81 ;;
    lilith) cidr=192.217.4.74/29; gw=192.217.4.73 ;;
    sachiel) cidr=192.217.3.130/26; gw=192.217.3.129 ;;
    comm-net) cidr=192.217.2.2/24; gw=192.217.2.1 ;;
    *) echo 'Node uji salah.'; exit 1 ;;
esac
ip link set lo up
ip link set eth0 up
ip -4 addr flush dev eth0 scope global
ip -4 addr add "$cidr" dev eth0
ip -4 route replace default via "$gw" dev eth0
printf 'nameserver 1.1.1.1
nameserver 8.8.8.8
' > /etc/resolv.conf
TEMP_NETWORK
chmod +x /root/m5-temp.sh
```

| Console | Command sesudah blok di atas |
| --- | --- |
| Armisael | `sh /root/m5-temp.sh armisael` |
| Lilith | `sh /root/m5-temp.sh lilith` |
| Sachiel | `sh /root/m5-temp.sh sachiel` |
| Comm-Net | `sh /root/m5-temp.sh comm-net` |

### Check untuk bukti SS - Armisael

```sh
# CONSOLE: ARMISAEL
mkdir -p /root/bukti-m5
{
    date
    ip -4 addr show eth0
    ip -4 route
    echo 'LILITH:'
    ping -c 3 -W 2 192.217.4.74
    echo 'SACHIEL:'
    ping -c 3 -W 2 192.217.3.130
    echo 'COMM-NET:'
    ping -c 3 -W 2 192.217.2.2
} 2>&1 | tee /root/bukti-m5/03-armisael.txt
```

**Harus terlihat:** ketiganya membalas. Ping ini juga menguji rute balik, karena echo reply harus kembali ke Armisael.

### Check untuk bukti SS - Gendo dan semua router

```sh
# CONSOLE: GENDO, LALU MASING-MASING ROUTER LAIN
{
    date
    hostname
    ip -4 route
    echo 'RUTE STATIS MILIK PANDUAN:'
    ip -4 route show proto static
} 2>&1 | tee /root/bukti-m5/03-routing.txt
```

**Harus terlihat:** tiga ringkasan pada Gendo dan satu default ke induk pada masing-masing non-Gendo. Rute statis tidak memakai subnet lain sebagai jalan pintas.

## 4. Internet melalui NAT dinamis di Gendo

### Hasil pengujian

**Hasil aktual:** Armisael dan Lilith berhasil ping `8.8.8.8` serta `deb.debian.org`, seluruhnya 3 paket terkirim dan 3 diterima. Domain ter-resolve menjadi `146.75.46.132` pada saat pengujian. Rule MASQUERADE Gendo mencatat **14 paket / 1002 byte**.
```text
Chain POSTROUTING (policy ACCEPT 11 packets, 1168 bytes)
1       14  1002 MASQUERADE  all  --  *      eth8    192.217.0.0/16       0.0.0.0/0
```
![Bukti aktual armisael — 019-armisael-04-internet.txt halaman 1](bukti/ss/019-armisael-04-internet.txt-p01.png)
![Bukti aktual gendo — 021-gendo-04-nat.txt halaman 1](bukti/ss/021-gendo-04-nat.txt-p01.png)
<details>
<summary>Seluruh SS aktual untuk nomor ini</summary>

**019. armisael — `date; hostname; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41; echo 'PING deb.debian.org'; ping -c 3 -W 2 deb.debian.org || exit 41` — exit `0`**

[Output lengkap armisael](bukti/teks/019-armisael-04-internet.txt)

![Bukti aktual armisael — 019-armisael-04-internet.txt halaman 1](bukti/ss/019-armisael-04-internet.txt-p01.png)

**020. lilith — `date; hostname; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41; echo 'PING deb.debian.org'; ping -c 3 -W 2 deb.debian.org || exit 41` — exit `0`**

[Output lengkap lilith](bukti/teks/020-lilith-04-internet.txt)

![Bukti aktual lilith — 020-lilith-04-internet.txt halaman 1](bukti/ss/020-lilith-04-internet.txt-p01.png)

**021. gendo — `iptables -t nat -nvL POSTROUTING --line-numbers` — exit `0`**

[Output lengkap gendo](bukti/teks/021-gendo-04-nat.txt)

![Bukti aktual gendo — 021-gendo-04-nat.txt halaman 1](bukti/ss/021-gendo-04-nat.txt-p01.png)

</details>


### Konfigurasi - hanya Gendo

```sh
# CONSOLE: GENDO
sh /root/gendo.sh nat
ip -4 route show default
iptables -t nat -S POSTROUTING
```

Action ini memasang `iptables`, `conntrack`, dan `tcpdump` di Gendo bila belum tersedia, lalu menerapkan:

```sh
iptables -t nat -A POSTROUTING -s 192.217.0.0/16 -o eth8 -j MASQUERADE
```

Baris di atas menjelaskan rule yang dibuat script; **tidak perlu ditambahkan manual lagi**. Batas `-s` memastikan hanya prefix internal yang diterjemahkan. `-o eth8` membatasi NAT ke arah NAT1, sehingga trafik antar-LAN tetap membawa source aslinya. MASQUERADE menggunakan alamat WAN saat itu, sehingga rule tidak perlu diubah ketika lease DHCP NAT1 berganti. Default route WAN juga mengikuti DHCP.

Engine aktual sesi ini mengisi resolver `192.168.122.1`, `1.1.1.1`, dan `8.8.8.8`. Pada host uji, resolver sudah diisi oleh script sementara. Host lain akan mendapatkannya pada nomor 6. Bila jaringan praktikum membatasi DNS publik, gunakan resolver yang memang diberikan NAT1 dan dapat dijangkau dari cabang, lalu sesuaikan fungsi `dns()` sebelum melanjutkan instalasi paket.

### Check untuk bukti SS - Armisael dan Lilith

```sh
# CONSOLE: ARMISAEL, LALU ULANGI DI LILITH
mkdir -p /root/bukti-m5
{
    date
    ip -4 route
    cat /etc/resolv.conf
    echo 'INTERNET BERDASARKAN IP:'
    ping -c 3 -W 2 8.8.8.8
    echo 'INTERNET BERDASARKAN NAMA DOMAIN:'
    ping -c 3 -W 2 deb.debian.org
} 2>&1 | tee /root/bukti-m5/04-internet.txt
```

### Check untuk bukti SS - Gendo

Jalankan sesudah kedua host melakukan ping.

```sh
# CONSOLE: GENDO
{
    date
    ip -br -4 addr show eth8
    ip -4 route show default
    iptables -t nat -S POSTROUTING
    iptables -t nat -nvL POSTROUTING --line-numbers
} 2>&1 | tee /root/bukti-m5/04-nat.txt
```

**Harus terlihat:** kedua ping berhasil, alamat WAN DHCP, rule MASQUERADE `192.217.0.0/16 -> eth8`, dan counter paket/byte rule bertambah untuk koneksi baru. Tabel NAT hanya diproses pada paket pembuka aliran; counternya tidak harus sama dengan jumlah seluruh echo request.

**Selesaikan nomor 4 dahulu.** Sesudah ini, node selain Gendo boleh memasang paket melalui jalur Gendo. Jika IP internet berhasil tetapi nama domain gagal, periksa resolver sebelum menjalankan instalasi.

## 5. Firewall pintu NAT1 pada Gendo

### Hasil pengujian

**Hasil aktual:** Gendo memakai policy `INPUT DROP`, `FORWARD DROP`, `OUTPUT ACCEPT`, dengan chain `GF_INPUT` dan `GF_FORWARD`. Armisael tetap dapat ping gateway Gendo, Lilith, dan `8.8.8.8`. Pengujian langsung koneksi baru dari sisi NAT1 tidak ada pada ZIP; penolakannya dinilai dari aturan yang ditampilkan.
```text
-P INPUT DROP
-P FORWARD DROP
-P OUTPUT ACCEPT
-A GF_FORWARD -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 ! -d 192.217.0.0/16 -i eth7 -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 -d 192.217.0.0/16 -i eth7 ! -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 ! -d 192.217.0.0/16 -i eth0 -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 -d 192.217.0.0/16 -i eth0 ! -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 ! -d 192.217.0.0/16 -i eth1 -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 -d 192.217.0.0/16 -i eth1 ! -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 ! -d 192.217.0.0/16 -i eth2 -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 -d 192.217.0.0/16 -i eth2 ! -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 ! -d 192.217.0.0/16 -i eth3 -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 -d 192.217.0.0/16 -i eth3 ! -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 ! -d 192.217.0.0/16 -i eth4 -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 -d 192.217.0.0/16 -i eth4 ! -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 ! -d 192.217.0.0/16 -i eth5 -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 -d 192.217.0.0/16 -i eth5 ! -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 ! -d 192.217.0.0/16 -i eth6 -o eth8 -j ACCEPT
-A GF_FORWARD -s 192.217.0.0/16 -d 192.217.0.0/16 -i eth6 ! -o eth8 -j ACCEPT
-A GF_FORWARD -j DROP
-A GF_INPUT -i lo -j ACCEPT
-A GF_INPUT -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
-A GF_INPUT -i eth8 -p udp -m udp --sport 67 --dport 68 -j ACCEPT
-A GF_INPUT -s 192.217.0.0/16 -i eth7 -j ACCEPT
-A GF_INPUT -s 192.217.0.0/16 -i eth0 -j ACCEPT
-A GF_INPUT -s 192.217.0.0/16 -i eth1 -j ACCEPT
-A GF_INPUT -s 192.217.0.0/16 -i eth2 -j ACCEPT
-A GF_INPUT -s 192.217.0.0/16 -i eth3 -j ACCEPT
-A GF_INPUT -s 192.217.0.0/16 -i eth4 -j ACCEPT
-A GF_INPUT -s 192.217.0.0/16 -i eth5 -j ACCEPT
-A GF_INPUT -s 192.217.0.0/16 -i eth6 -j ACCEPT
-A GF_INPUT -j DROP
-P PREROUTING ACCEPT
-P INPUT ACCEPT
-P OUTPUT ACCEPT
-P POSTROUTING ACCEPT
```
![Bukti aktual gendo — 023-gendo-05-firewall.txt halaman 1](bukti/ss/023-gendo-05-firewall.txt-p01.png)
![Bukti aktual armisael — 022-armisael-05-armisael.txt halaman 2](bukti/ss/022-armisael-05-armisael.txt-p02.png)
<details>
<summary>Seluruh SS aktual untuk nomor ini</summary>

**022. armisael — `date; hostname; echo 'PING 192.217.4.105'; ping -c 3 -W 2 192.217.4.105 || exit 41; echo 'PING 192.217.4.74'; ping -c 3 -W 2 192.217.4.74 || exit 41; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `0`**

[Output lengkap armisael](bukti/teks/022-armisael-05-armisael.txt)

![Bukti aktual armisael — 022-armisael-05-armisael.txt halaman 1](bukti/ss/022-armisael-05-armisael.txt-p01.png)

![Bukti aktual armisael — 022-armisael-05-armisael.txt halaman 2](bukti/ss/022-armisael-05-armisael.txt-p02.png)

**023. gendo — `iptables -S; iptables -t nat -S` — exit `0`**

[Output lengkap gendo](bukti/teks/023-gendo-05-firewall.txt)

![Bukti aktual gendo — 023-gendo-05-firewall.txt halaman 1](bukti/ss/023-gendo-05-firewall.txt-p01.png)

![Bukti aktual gendo — 023-gendo-05-firewall.txt halaman 2](bukti/ss/023-gendo-05-firewall.txt-p02.png)

</details>


### Konfigurasi - hanya Gendo

```sh
# CONSOLE: GENDO
sh /root/gendo.sh firewall
```

`/root/gendo.sh` berisi salinan mandiri implementasi IP, routing, NAT, dan firewall; semua fungsi yang diperlukan berada di dalam file itu. File `/root/geofront.sh` dipakai untuk membuatnya. Action `boot` dalam script Gendo memulihkan semuanya sesuai fase yang sudah dikerjakan.

Firewall menggunakan chain `GF_INPUT` dan `GF_FORWARD`, dengan jump pada urutan pertama chain bawaan. Policy **INPUT DROP**, **FORWARD DROP**, dan **OUTPUT ACCEPT**. Rinciannya:

| Jalur | Yang diizinkan |
| --- | --- |
| INPUT | Loopback; ESTABLISHED/RELATED; DHCP UDP 67 ke 68 dari eth8; source internal melalui eth0-eth7 ke Gendo |
| FORWARD | ESTABLISHED/RELATED; source internal dari eth0-eth7 keluar eth8; komunikasi internal ke internal dari sisi internal |
| Koneksi baru dari eth8 | Tidak memiliki izin INPUT/FORWARD dan jatuh ke DROP |

Izin `-i eth0 ... eth7` pada chain milik panduan membatasi trafik internal ke sisi internal; koneksi baru yang datang dari WAN `eth8` tetap ditolak. Pembuatan chain dan jump bersifat idempotent: pengulangan mengisi ulang chain milik panduan dan tidak menggandakan jump.

### Check untuk bukti SS - Gendo

```sh
# CONSOLE: GENDO
{
    date
    iptables -S
    iptables -t nat -S
    iptables -nvL GF_INPUT --line-numbers
    iptables -nvL GF_FORWARD --line-numbers
    ip -4 route show default
    cat /proc/sys/net/ipv4/ip_forward
} 2>&1 | tee /root/bukti-m5/05-firewall.txt
```

### Check untuk bukti SS - Armisael

```sh
# CONSOLE: ARMISAEL
{
    date
    ping -c 3 -W 2 192.217.4.129
    ping -c 3 -W 2 192.217.4.74
    ping -c 3 -W 2 8.8.8.8
    ping -c 3 -W 2 deb.debian.org
} 2>&1 | tee /root/bukti-m5/05-armisael.txt
```

**Harus terlihat:** policy INPUT/FORWARD DROP; ping ke Gendo, antar-LAN, internet, dan nama domain tetap berhasil. DHCP WAN tetap diizinkan pada INPUT, sehingga pembaruan lease tidak terhalang. Untuk nomor 5 tidak perlu memasang aturan blokir pada node lain.

## 6. IP statis permanen seluruh node non-router

### Hasil pengujian

**Hasil aktual:** seluruh 25 host lulus pemeriksaan IP dan gateway. Setelah Stop/Start Unit-01, alamat tetap `192.217.4.66/29`, default gateway `192.217.4.65`, dan marker startup menunjukkan `BOOT OK: Unit-01 stage=6`. Ping gateway berhasil tanpa packet loss.
```text
eth0             UNKNOWN        192.217.4.66/29 
default via 192.217.4.65 dev eth0 
192.217.4.64/29 dev eth0 proto kernel scope link src 192.217.4.66 
BOOT OK: Unit-01 stage=6
3 packets transmitted, 3 received, 0% packet loss, time 2064ms
```
![Bukti aktual unit-01 — 049-unit-01-06-unit-01-setelah-restart.txt halaman 1](bukti/ss/049-unit-01-06-unit-01-setelah-restart.txt-p01.png)
<details>
<summary>Seluruh SS aktual untuk nomor ini</summary>

**024. quarters — `sh /root/quarters.sh check` — exit `0`**

[Output lengkap quarters](bukti/teks/024-quarters-06-host-gateway.txt)

![Bukti aktual quarters — 024-quarters-06-host-gateway.txt halaman 1](bukti/ss/024-quarters-06-host-gateway.txt-p01.png)

**025. comm-net — `sh /root/comm-net.sh check` — exit `0`**

[Output lengkap comm-net](bukti/teks/025-comm-net-06-host-gateway.txt)

![Bukti aktual comm-net — 025-comm-net-06-host-gateway.txt halaman 1](bukti/ss/025-comm-net-06-host-gateway.txt-p01.png)

**026. hangar-crew — `sh /root/hangar-crew.sh check` — exit `0`**

[Output lengkap hangar-crew](bukti/teks/026-hangar-crew-06-host-gateway.txt)

![Bukti aktual hangar-crew — 026-hangar-crew-06-host-gateway.txt halaman 1](bukti/ss/026-hangar-crew-06-host-gateway.txt-p01.png)

**027. sachiel — `sh /root/sachiel.sh check` — exit `0`**

[Output lengkap sachiel](bukti/teks/027-sachiel-06-host-gateway.txt)

![Bukti aktual sachiel — 027-sachiel-06-host-gateway.txt halaman 1](bukti/ss/027-sachiel-06-host-gateway.txt-p01.png)

**028. medic-bay — `sh /root/medic-bay.sh check` — exit `0`**

[Output lengkap medic-bay](bukti/teks/028-medic-bay-06-host-gateway.txt)

![Bukti aktual medic-bay — 028-medic-bay-06-host-gateway.txt halaman 1](bukti/ss/028-medic-bay-06-host-gateway.txt-p01.png)

**029. pen-pen — `sh /root/pen-pen.sh check` — exit `0`**

[Output lengkap pen-pen](bukti/teks/029-pen-pen-06-host-gateway.txt)

![Bukti aktual pen-pen — 029-pen-pen-06-host-gateway.txt halaman 1](bukti/ss/029-pen-pen-06-host-gateway.txt-p01.png)

**030. relay-node — `sh /root/relay-node.sh check` — exit `0`**

[Output lengkap relay-node](bukti/teks/030-relay-node-06-host-gateway.txt)

![Bukti aktual relay-node — 030-relay-node-06-host-gateway.txt halaman 1](bukti/ss/030-relay-node-06-host-gateway.txt-p01.png)

**031. garden-staff — `sh /root/garden-staff.sh check` — exit `0`**

[Output lengkap garden-staff](bukti/teks/031-garden-staff-06-host-gateway.txt)

![Bukti aktual garden-staff — 031-garden-staff-06-host-gateway.txt halaman 1](bukti/ss/031-garden-staff-06-host-gateway.txt-p01.png)

**032. dock-crew — `sh /root/dock-crew.sh check` — exit `0`**

[Output lengkap dock-crew](bukti/teks/032-dock-crew-06-host-gateway.txt)

![Bukti aktual dock-crew — 032-dock-crew-06-host-gateway.txt halaman 1](bukti/ss/032-dock-crew-06-host-gateway.txt-p01.png)

**033. entry-plug — `sh /root/entry-plug.sh check` — exit `0`**

[Output lengkap entry-plug](bukti/teks/033-entry-plug-06-host-gateway.txt)

![Bukti aktual entry-plug — 033-entry-plug-06-host-gateway.txt halaman 1](bukti/ss/033-entry-plug-06-host-gateway.txt-p01.png)

**034. dummy-plug — `sh /root/dummy-plug.sh check` — exit `0`**

[Output lengkap dummy-plug](bukti/teks/034-dummy-plug-06-host-gateway.txt)

![Bukti aktual dummy-plug — 034-dummy-plug-06-host-gateway.txt halaman 1](bukti/ss/034-dummy-plug-06-host-gateway.txt-p01.png)

**035. magi-casper — `sh /root/magi-casper.sh check` — exit `0`**

[Output lengkap magi-casper](bukti/teks/035-magi-casper-06-host-gateway.txt)

![Bukti aktual magi-casper — 035-magi-casper-06-host-gateway.txt halaman 1](bukti/ss/035-magi-casper-06-host-gateway.txt-p01.png)

**036. magi-balthasar — `sh /root/magi-balthasar.sh check` — exit `0`**

[Output lengkap magi-balthasar](bukti/teks/036-magi-balthasar-06-host-gateway.txt)

![Bukti aktual magi-balthasar — 036-magi-balthasar-06-host-gateway.txt halaman 1](bukti/ss/036-magi-balthasar-06-host-gateway.txt-p01.png)

**037. magi-melchior — `sh /root/magi-melchior.sh check` — exit `0`**

[Output lengkap magi-melchior](bukti/teks/037-magi-melchior-06-host-gateway.txt)

![Bukti aktual magi-melchior — 037-magi-melchior-06-host-gateway.txt halaman 1](bukti/ss/037-magi-melchior-06-host-gateway.txt-p01.png)

**038. unit-01 — `sh /root/unit-01.sh check` — exit `0`**

[Output lengkap unit-01](bukti/teks/038-unit-01-06-host-gateway.txt)

![Bukti aktual unit-01 — 038-unit-01-06-host-gateway.txt halaman 1](bukti/ss/038-unit-01-06-host-gateway.txt-p01.png)

**039. unit-02 — `sh /root/unit-02.sh check` — exit `0`**

[Output lengkap unit-02](bukti/teks/039-unit-02-06-host-gateway.txt)

![Bukti aktual unit-02 — 039-unit-02-06-host-gateway.txt halaman 1](bukti/ss/039-unit-02-06-host-gateway.txt-p01.png)

**040. unit-00 — `sh /root/unit-00.sh check` — exit `0`**

[Output lengkap unit-00](bukti/teks/040-unit-00-06-host-gateway.txt)

![Bukti aktual unit-00 — 040-unit-00-06-host-gateway.txt halaman 1](bukti/ss/040-unit-00-06-host-gateway.txt-p01.png)

**041. lilith — `sh /root/lilith.sh check` — exit `0`**

[Output lengkap lilith](bukti/teks/041-lilith-06-host-gateway.txt)

![Bukti aktual lilith — 041-lilith-06-host-gateway.txt halaman 1](bukti/ss/041-lilith-06-host-gateway.txt-p01.png)

**042. adam — `sh /root/adam.sh check` — exit `0`**

[Output lengkap adam](bukti/teks/042-adam-06-host-gateway.txt)

![Bukti aktual adam — 042-adam-06-host-gateway.txt halaman 1](bukti/ss/042-adam-06-host-gateway.txt-p01.png)

**043. zeruel — `sh /root/zeruel.sh check` — exit `0`**

[Output lengkap zeruel](bukti/teks/043-zeruel-06-host-gateway.txt)

![Bukti aktual zeruel — 043-zeruel-06-host-gateway.txt halaman 1](bukti/ss/043-zeruel-06-host-gateway.txt-p01.png)

**044. armisael — `sh /root/armisael.sh check` — exit `0`**

[Output lengkap armisael](bukti/teks/044-armisael-06-host-gateway.txt)

![Bukti aktual armisael — 044-armisael-06-host-gateway.txt halaman 1](bukti/ss/044-armisael-06-host-gateway.txt-p01.png)

**045. radar-array — `sh /root/radar-array.sh check` — exit `0`**

[Output lengkap radar-array](bukti/teks/045-radar-array-06-host-gateway.txt)

![Bukti aktual radar-array — 045-radar-array-06-host-gateway.txt halaman 1](bukti/ss/045-radar-array-06-host-gateway.txt-p01.png)

**046. archive-vault — `sh /root/archive-vault.sh check` — exit `0`**

[Output lengkap archive-vault](bukti/teks/046-archive-vault-06-host-gateway.txt)

![Bukti aktual archive-vault — 046-archive-vault-06-host-gateway.txt halaman 1](bukti/ss/046-archive-vault-06-host-gateway.txt-p01.png)

**047. spy — `sh /root/spy.sh check` — exit `0`**

[Output lengkap spy](bukti/teks/047-spy-06-host-gateway.txt)

![Bukti aktual spy — 047-spy-06-host-gateway.txt halaman 1](bukti/ss/047-spy-06-host-gateway.txt-p01.png)

**048. tokyo3-core — `sh /root/tokyo3-core.sh check` — exit `0`**

[Output lengkap tokyo3-core](bukti/teks/048-tokyo3-core-06-host-gateway.txt)

![Bukti aktual tokyo3-core — 048-tokyo3-core-06-host-gateway.txt halaman 1](bukti/ss/048-tokyo3-core-06-host-gateway.txt-p01.png)

**049. unit-01 — `ip -br -4 addr || exit 42; ip -4 route; tail -n 1 /root/geofront-boot.log | grep -F 'BOOT OK: Unit-01 stage=6' || exit 43; ping -c 3 -W 2 192.217.4.65` — exit `0`**

[Output lengkap unit-01](bukti/teks/049-unit-01-06-unit-01-setelah-restart.txt)

![Bukti aktual unit-01 — 049-unit-01-06-unit-01-setelah-restart.txt halaman 1](bukti/ss/049-unit-01-06-unit-01-setelah-restart.txt-p01.png)

</details>


### Konfigurasi - semua 25 host

Salin **blok script utama pada nomor 2** ke masing-masing host, atau tempatkan `scripts/geofront.sh` di `/root/geofront.sh` melalui fasilitas GNS3. Kemudian jalankan command yang sesuai console di bawah. Script menulis `/etc/network/interfaces`, gateway, DNS, hostname, dan script node dalam `/root`.

Empat host uji nomor 3 memakai alamat yang sama, sehingga IP sementara digantikan konfigurasi permanen tanpa mengubah tabel VLSM.

| Console | Command |
| --- | --- |
| Quarters | `sh /root/geofront.sh quarters network` |
| Comm-Net | `sh /root/geofront.sh comm-net network` |
| Hangar-Crew | `sh /root/geofront.sh hangar-crew network` |
| Sachiel | `sh /root/geofront.sh sachiel network` |
| Medic-Bay | `sh /root/geofront.sh medic-bay network` |
| Pen-Pen | `sh /root/geofront.sh pen-pen network` |
| Relay-Node | `sh /root/geofront.sh relay-node network` |
| Garden-Staff | `sh /root/geofront.sh garden-staff network` |
| Dock-Crew | `sh /root/geofront.sh dock-crew network` |
| Entry-Plug | `sh /root/geofront.sh entry-plug network` |
| Dummy-Plug | `sh /root/geofront.sh dummy-plug network` |
| Magi-Casper | `sh /root/geofront.sh magi-casper network` |
| Magi-Balthasar | `sh /root/geofront.sh magi-balthasar network` |
| Magi-Melchior | `sh /root/geofront.sh magi-melchior network` |
| Unit-01 | `sh /root/geofront.sh unit-01 network` |
| Unit-02 | `sh /root/geofront.sh unit-02 network` |
| Unit-00 | `sh /root/geofront.sh unit-00 network` |
| Lilith | `sh /root/geofront.sh lilith network` |
| Adam | `sh /root/geofront.sh adam network` |
| Zeruel | `sh /root/geofront.sh zeruel network` |
| Armisael | `sh /root/geofront.sh armisael network` |
| Radar-Array | `sh /root/geofront.sh radar-array network` |
| Archive-Vault | `sh /root/geofront.sh archive-vault network` |
| Spy | `sh /root/geofront.sh spy network` |
| Tokyo3-Core | `sh /root/geofront.sh tokyo3-core network` |

### Konfigurasi startup GNS3 - supaya bertahan setelah Stop/Start

Pastikan `/root` adalah direktori/volume persisten pada template container. Jika template tidak menyimpannya, tambahkan `/root` pada **Extra volumes** sebelum mengandalkan startup. GNS3 menyimpan `/etc/network` per project; aturan runtime, proses, serta paket tambahan tidak otomatis dijamin bertahan.

Sesudah script node dibuat, isi **Start command** GNS3 pada seluruh node container yang dikonfigurasi dengan command berikut. Pengaturan ini dimasukkan di menu konfigurasi node GNS3, bukan sebagai command console biasa.

```text
/bin/sh -c 'r=$(cat /root/geofront-role); /bin/sh "/root/$r.sh" boot >> /root/geofront-boot.log 2>&1 || tail -n 40 /root/geofront-boot.log; exec /bin/sh'
```

Script membaca fase tersimpan. Router memulihkan jaringan/routing; Gendo juga memulihkan NAT/firewall. Host memulihkan IP, gateway, DNS, dan layanan jika nomor 7/8 sudah diterapkan. Bila paket layanan hilang setelah restart, script memasangnya lagi; karena itu pada startup seluruh project, hidupkan router dari Gendo ke bawah dahulu, baru host layanan setelah jalur internet pulih.

Untuk bukti nomor 6, cukup **Stop lalu Start Unit-01 saja**, sementara router tetap hidup. Jangan menerapkan IP Unit-01 manual sesudah Start sebelum mengambil bukti.

### Check untuk bukti SS - Unit-01

Jika `ip -br` belum didukung image Alpine, pasang alat pemeriksaan melalui script node, setelah nomor 4 berhasil:

```sh
# CONSOLE: UNIT-01; HANYA JIKA ip -br BELUM DIDUKUNG
sh /root/unit-01.sh tools
```

Setelah konfigurasi, lalu ulangi sesudah Unit-01 Stop/Start:

```sh
# CONSOLE: UNIT-01
{
    date
    hostname
    ip -br -4 addr
    ip -4 route
    cat /etc/network/interfaces
    cat /etc/resolv.conf
    tail -n 5 /root/geofront-boot.log 2>/dev/null || true
    ping -c 3 -W 2 192.217.4.65
} 2>&1 | tee /root/bukti-m5/06-unit-01.txt
```

**Harus terlihat:** hostname Unit-01, `eth0 192.217.4.66/29`, default via `192.217.4.65`, dan gateway membalas. Sesudah restart, log menampilkan `BOOT OK: Unit-01 stage=6`.

### Check tambahan - seluruh host

```sh
# CONSOLE: SETIAP NODE NON-ROUTER
r=$(cat /root/geofront-role)
sh "/root/$r.sh" check 2>&1 | tee /root/bukti-m5/06-host-gateway.txt
```

**Harus terlihat:** setiap host memiliki alamat pada tabel, satu default route ke gateway LAN-nya, dan ping gateway berhasil.

## 7. Listener MAGI di TCP 5000 dan 5001

### Hasil setelah perbaikan paket

Pada sesi `20261127-233332-align7-8717`, **iptables dan netcat-traditional terpasang pada ketiga MAGI melalui script `/root/<nama>.sh`**. Pemeriksaan `ss` serta `/proc/<pid>/exe` menunjukkan empat socket listener dijalankan oleh **`/usr/bin/nc.traditional`**. Keempat pesan baru dari Lilith diterima persis oleh penerima yang dituju. Seluruh 14 rekaman tahap ini berstatus exit `0`.

| Node | IP | Port TCP | Status paket | Binary listener |
| --- | --- | --- | --- | --- |
| Magi-Casper | 192.217.4.58 | 5000 | iptables dan netcat-traditional terpasang | nc.traditional |
| Magi-Balthasar | 192.217.4.59 | 5000, 5001 | iptables dan netcat-traditional terpasang | nc.traditional |
| Magi-Melchior | 192.217.4.60 | 5000 | iptables dan netcat-traditional terpasang | nc.traditional |

![Soal 7 setelah perbaikan — magi-casper — bukti 002](bukti/align7/ss/002-magi-casper-07-paket-dan-listener-traditional.txt-p01.png)

[Output magi-casper](bukti/align7/teks/002-magi-casper-07-paket-dan-listener-traditional.txt)

![Soal 7 setelah perbaikan — magi-balthasar — bukti 004](bukti/align7/ss/004-magi-balthasar-07-paket-dan-listener-traditional.txt-p01.png)

[Output magi-balthasar](bukti/align7/teks/004-magi-balthasar-07-paket-dan-listener-traditional.txt)

![Soal 7 setelah perbaikan — magi-melchior — bukti 006](bukti/align7/ss/006-magi-melchior-07-paket-dan-listener-traditional.txt-p01.png)

[Output magi-melchior](bukti/align7/teks/006-magi-melchior-07-paket-dan-listener-traditional.txt)

### Konfigurasi yang diterapkan

Engine perbaikan aktual tersimpan di [scripts/geofront-soal7.sh](scripts/geofront-soal7.sh). Salinan mandiri script Casper, Balthasar, dan Melchior dalam folder `scripts` sudah memakai versi ini. Script memastikan status paket Debian; bila paket belum terpasang, script menjalankan instalasi sebelum menyalakan layanan. Binary listener MAGI dipilih secara eksplisit melalui `command -v nc.traditional`.


```sh
# Console MAGI-CASPER
sh /root/magi-casper.sh services

# Console MAGI-BALTHASAR
sh /root/magi-balthasar.sh services

# Console MAGI-MELCHIOR
sh /root/magi-melchior.sh services
```
Sebelum mengganti listener, script dan log lama dicadangkan. Supervisor yang dihentikan harus cocok dengan role, port, mode, dan binary netcat milik layanan tersebut. Log penerimaan sebelumnya dipertahankan. Mode pesan menjalankan `nc.traditional -l -p PORT -q -1` di dalam supervisor berulang, sehingga stdin kosong tidak memutus penerimaan sebelum pesan tiba.

### Pemeriksaan paket dan listener

Jalankan pada setiap MAGI:

```sh
dpkg-query -W -f='${binary:Package}: ${Status}\n' iptables netcat-traditional
ss -ltnp

# Contoh Casper; sesuaikan nama dan port pada dua MAGI lain.
child=$(cat /root/listeners/magi-casper-5000.child.pid)
readlink -f /proc/"$child"/exe
```
### Empat pengiriman dan penerimaan dari Lilith

Pengujian menggunakan pesan unik sesi baru agar isi log lama tidak dianggap sebagai keberhasilan pengujian. Tiap pengiriman menghasilkan `nc_exit=0`; di bawah ini adalah isi penerimaan yang dicocokkan persis.

**magi-casper — 5000**

```text
LILITH_TRADITIONAL_magi-casper_5000_20261127-233332-fa2e9e
```
![Soal 7 setelah perbaikan — magi-casper — bukti 008](bukti/align7/ss/008-magi-casper-07-terima-5000.txt-p01.png)

**magi-balthasar — 5000**

```text
LILITH_TRADITIONAL_magi-balthasar_5000_20261127-233332-fa2e9e
```
![Soal 7 setelah perbaikan — magi-balthasar — bukti 010](bukti/align7/ss/010-magi-balthasar-07-terima-5000.txt-p01.png)

**magi-melchior — 5000**

```text
LILITH_TRADITIONAL_magi-melchior_5000_20261127-233332-fa2e9e
```
![Soal 7 setelah perbaikan — magi-melchior — bukti 012](bukti/align7/ss/012-magi-melchior-07-terima-5000.txt-p01.png)

**magi-balthasar — 5001**

```text
LILITH_TRADITIONAL_magi-balthasar_5001_20261127-233332-fa2e9e
```
![Soal 7 setelah perbaikan — magi-balthasar — bukti 014](bukti/align7/ss/014-magi-balthasar-07-terima-5001.txt-p01.png)

Perintah pengiriman dari Lilith yang bisa dipakai untuk pemeriksaan ulang:

```sh
nc_binary=$(sh /root/lilith.sh client-bin) || exit 127
printf '%s\n' 'LILITH_TRADITIONAL_magi-casper_5000_UJI_BARU' | "$nc_binary" -q 1 -w 5 192.217.4.58 5000 || exit 1
printf '%s\n' 'LILITH_TRADITIONAL_magi-balthasar_5000_UJI_BARU' | "$nc_binary" -q 1 -w 5 192.217.4.59 5000 || exit 1
printf '%s\n' 'LILITH_TRADITIONAL_magi-melchior_5000_UJI_BARU' | "$nc_binary" -q 1 -w 5 192.217.4.60 5000 || exit 1
printf '%s\n' 'LILITH_TRADITIONAL_magi-balthasar_5001_UJI_BARU' | "$nc_binary" -q 1 -w 5 192.217.4.59 5001 || exit 1
```
Pada penerima, periksa `/root/listeners/<nama>-<port>.received.log` dan cari pesan baru yang dikirim. [Bukti paket dan pengujian nomor 7](bukti/INDEX.md#nomor-7-setelah-perbaikan) menyimpan hasil aktual.

<details>
<summary>Seluruh 14 SS perbaikan nomor 7</summary>

**ALIGN7-001 · magi-casper · exit 0**

[Output magi-casper](bukti/align7/teks/001-magi-casper-07-sebelum-paket.txt)

![Soal 7 setelah perbaikan — magi-casper — bukti 001](bukti/align7/ss/001-magi-casper-07-sebelum-paket.txt-p01.png)

**ALIGN7-002 · magi-casper · exit 0**

[Output magi-casper](bukti/align7/teks/002-magi-casper-07-paket-dan-listener-traditional.txt)

![Soal 7 setelah perbaikan — magi-casper — bukti 002](bukti/align7/ss/002-magi-casper-07-paket-dan-listener-traditional.txt-p01.png)

**ALIGN7-003 · magi-balthasar · exit 0**

[Output magi-balthasar](bukti/align7/teks/003-magi-balthasar-07-sebelum-paket.txt)

![Soal 7 setelah perbaikan — magi-balthasar — bukti 003](bukti/align7/ss/003-magi-balthasar-07-sebelum-paket.txt-p01.png)

**ALIGN7-004 · magi-balthasar · exit 0**

[Output magi-balthasar](bukti/align7/teks/004-magi-balthasar-07-paket-dan-listener-traditional.txt)

![Soal 7 setelah perbaikan — magi-balthasar — bukti 004](bukti/align7/ss/004-magi-balthasar-07-paket-dan-listener-traditional.txt-p01.png)

**ALIGN7-005 · magi-melchior · exit 0**

[Output magi-melchior](bukti/align7/teks/005-magi-melchior-07-sebelum-paket.txt)

![Soal 7 setelah perbaikan — magi-melchior — bukti 005](bukti/align7/ss/005-magi-melchior-07-sebelum-paket.txt-p01.png)

**ALIGN7-006 · magi-melchior · exit 0**

[Output magi-melchior](bukti/align7/teks/006-magi-melchior-07-paket-dan-listener-traditional.txt)

![Soal 7 setelah perbaikan — magi-melchior — bukti 006](bukti/align7/ss/006-magi-melchior-07-paket-dan-listener-traditional.txt-p01.png)

**ALIGN7-007 · lilith · exit 0**

[Output lilith](bukti/align7/teks/007-lilith-07-kirim-magi-casper-5000.txt)

![Soal 7 setelah perbaikan — lilith — bukti 007](bukti/align7/ss/007-lilith-07-kirim-magi-casper-5000.txt-p01.png)

**ALIGN7-008 · magi-casper · exit 0**

[Output magi-casper](bukti/align7/teks/008-magi-casper-07-terima-5000.txt)

![Soal 7 setelah perbaikan — magi-casper — bukti 008](bukti/align7/ss/008-magi-casper-07-terima-5000.txt-p01.png)

**ALIGN7-009 · lilith · exit 0**

[Output lilith](bukti/align7/teks/009-lilith-07-kirim-magi-balthasar-5000.txt)

![Soal 7 setelah perbaikan — lilith — bukti 009](bukti/align7/ss/009-lilith-07-kirim-magi-balthasar-5000.txt-p01.png)

**ALIGN7-010 · magi-balthasar · exit 0**

[Output magi-balthasar](bukti/align7/teks/010-magi-balthasar-07-terima-5000.txt)

![Soal 7 setelah perbaikan — magi-balthasar — bukti 010](bukti/align7/ss/010-magi-balthasar-07-terima-5000.txt-p01.png)

**ALIGN7-011 · lilith · exit 0**

[Output lilith](bukti/align7/teks/011-lilith-07-kirim-magi-melchior-5000.txt)

![Soal 7 setelah perbaikan — lilith — bukti 011](bukti/align7/ss/011-lilith-07-kirim-magi-melchior-5000.txt-p01.png)

**ALIGN7-012 · magi-melchior · exit 0**

[Output magi-melchior](bukti/align7/teks/012-magi-melchior-07-terima-5000.txt)

![Soal 7 setelah perbaikan — magi-melchior — bukti 012](bukti/align7/ss/012-magi-melchior-07-terima-5000.txt-p01.png)

**ALIGN7-013 · lilith · exit 0**

[Output lilith](bukti/align7/teks/013-lilith-07-kirim-magi-balthasar-5001.txt)

![Soal 7 setelah perbaikan — lilith — bukti 013](bukti/align7/ss/013-lilith-07-kirim-magi-balthasar-5001.txt-p01.png)

**ALIGN7-014 · magi-balthasar · exit 0**

[Output magi-balthasar](bukti/align7/teks/014-magi-balthasar-07-terima-5001.txt)

![Soal 7 setelah perbaikan — magi-balthasar — bukti 014](bukti/align7/ss/014-magi-balthasar-07-terima-5001.txt-p01.png)

</details>


Bukti akhir nomor 7 menggunakan hasil sesi align7 di atas. Indeks bukti juga menyimpan pengujian awal sebagai dokumentasi kondisi sebelum paket diselaraskan.

## 8. Layanan normal Pen-Pen dan Tokyo3-Core

### Hasil pengujian

**Hasil aktual:** tiga koneksi layanan memberikan banner yang sesuai. Kedua pengujian port 22 menghasilkan `CLOSED_EXIT=1 DURATION=0`, sehingga gagal segera dan bukan menunggu timeout penuh.
```text
Welcome to Pen-Pen
Welcome to Tokyo3-Core
syifa imutz
CLOSED_EXIT=1 DURATION=0
CLOSED_EXIT=1 DURATION=0
```
![Bukti aktual lilith — 058-lilith-08-banner-192.217.3.195-80.txt halaman 1](bukti/ss/058-lilith-08-banner-192.217.3.195-80.txt-p01.png)
![Bukti aktual lilith — 060-lilith-08-banner-192.217.4.106-8080.txt halaman 1](bukti/ss/060-lilith-08-banner-192.217.4.106-8080.txt-p01.png)
<details>
<summary>Seluruh SS aktual untuk nomor ini</summary>

**058. lilith — `printf '\n' | nc -w 3 192.217.3.195 80` — exit `0`**

[Output lengkap lilith](bukti/teks/058-lilith-08-banner-192.217.3.195-80.txt)

![Bukti aktual lilith — 058-lilith-08-banner-192.217.3.195-80.txt halaman 1](bukti/ss/058-lilith-08-banner-192.217.3.195-80.txt-p01.png)

**059. lilith — `printf '\n' | nc -w 3 192.217.4.106 80` — exit `0`**

[Output lengkap lilith](bukti/teks/059-lilith-08-banner-192.217.4.106-80.txt)

![Bukti aktual lilith — 059-lilith-08-banner-192.217.4.106-80.txt halaman 1](bukti/ss/059-lilith-08-banner-192.217.4.106-80.txt-p01.png)

**060. lilith — `printf '\n' | nc -w 3 192.217.4.106 8080` — exit `0`**

[Output lengkap lilith](bukti/teks/060-lilith-08-banner-192.217.4.106-8080.txt)

![Bukti aktual lilith — 060-lilith-08-banner-192.217.4.106-8080.txt halaman 1](bukti/ss/060-lilith-08-banner-192.217.4.106-8080.txt-p01.png)

**061. lilith — `start=$(date +%s); nc -w 5 192.217.3.195 22 < /dev/null; rc=$?; end=$(date +%s); echo CLOSED_EXIT=$rc DURATION=$((end-start)); test $rc -ne 0 && test $((end-start)) -lt 4` — exit `0`**

[Output lengkap lilith](bukti/teks/061-lilith-08-port22-192.217.3.195.txt)

![Bukti aktual lilith — 061-lilith-08-port22-192.217.3.195.txt halaman 1](bukti/ss/061-lilith-08-port22-192.217.3.195.txt-p01.png)

**062. lilith — `start=$(date +%s); nc -w 5 192.217.4.106 22 < /dev/null; rc=$?; end=$(date +%s); echo CLOSED_EXIT=$rc DURATION=$((end-start)); test $rc -ne 0 && test $((end-start)) -lt 4` — exit `0`**

[Output lengkap lilith](bukti/teks/062-lilith-08-port22-192.217.4.106.txt)

![Bukti aktual lilith — 062-lilith-08-port22-192.217.4.106.txt halaman 1](bukti/ss/062-lilith-08-port22-192.217.4.106.txt-p01.png)

</details>


### Konfigurasi - kedua node layanan

| Console | Command | Balasan |
| --- | --- | --- |
| Pen-Pen | `sh /root/pen-pen.sh services` | TCP 80: `Welcome to Pen-Pen` |
| Tokyo3-Core | `sh /root/tokyo3-core.sh services` | TCP 80: `Welcome to Tokyo3-Core`; TCP 8080: `syifa imutz` |

Hostname sudah diatur oleh nomor 6, sehingga format `Welcome to {hostname}` sesuai soal. Listener ini menyajikan teks melalui TCP untuk pengujian `nc`.

### Check untuk bukti SS - Lilith, tiga port layanan

```sh
# CONSOLE: LILITH
{
    date
    echo 'PEN-PEN TCP 80:'
    printf '
' | nc -w 3 192.217.3.195 80
    echo "exit=$?"
    echo 'TOKYO3-CORE TCP 80:'
    printf '
' | nc -w 3 192.217.4.106 80
    echo "exit=$?"
    echo 'TOKYO3-CORE TCP 8080:'
    printf '
' | nc -w 3 192.217.4.106 8080
    echo "exit=$?"
} 2>&1 | tee /root/bukti-m5/08-lilith-layanan.txt
```

### Check untuk bukti SS - Lilith, port tidak dilayani

Port 22 pada kedua target harus tertutup dan langsung memberi kegagalan TCP. Jangan membuat rule DROP untuk uji ini, karena DROP membuat koneksi menunggu timeout.

```sh
# CONSOLE: LILITH
{
    date
    for target in 192.217.3.195 192.217.4.106; do
        echo "UJI PORT TERTUTUP: $target:22"
        mulai=$(date +%s)
        nc -w 5 "$target" 22 < /dev/null
        hasil=$?
        selesai=$(date +%s)
        echo "exit=$hasil; durasi=$((selesai-mulai)) detik; batas timeout=5 detik"
    done
} 2>&1 | tee /root/bukti-m5/08-lilith-port22.txt
```

### Check untuk bukti SS - Pen-Pen dan Tokyo3-Core

```sh
# CONSOLE: PEN-PEN, LALU TOKYO3-CORE
{
    date
    hostname
    ss -ltnp
    iptables -S
} 2>&1 | tee /root/bukti-m5/08-listener.txt
```

**Harus terlihat:** tiga balasan tepat; port 22 tidak LISTEN; uji port 22 menghasilkan exit nonzero secara cepat, biasanya 0-1 detik, jauh sebelum batas 5 detik. Jika port 22 ternyata dipakai proses lain, identifikasi proses dari `ss -ltnp` dan periksa penyebabnya sebelum mengulang uji.

## 9. Sabotase routing Shigeru dan pemulihan semua penyebab

### Hasil pengujian

**Hasil aktual:** sebelum sabotase Lilith dapat ping Armisael. Sesudah sabotase ping tersebut gagal (exit `41`), sementara Armisael masih dapat ping gateway lokal `192.217.4.81`. Setelah keempat penyebab diperbaiki, Lilith→Armisael, Armisael→Lilith, dan Armisael→internet kembali berhasil.
```text
0
default via 192.217.4.162 dev eth2 
blackhole 192.217.4.72/29 
192.217.4.80/29 dev eth1 proto kernel scope link src 192.217.4.81 
192.217.4.88/29 via 192.217.4.162 dev eth2 proto static 
192.217.4.128/30 dev eth0 proto kernel scope link src 192.217.4.130 
192.217.4.160/30 dev eth2 proto kernel scope link src 192.217.4.161 
0:	from all lookup local
90:	from all iif eth1 lookup 100
32766:	from all lookup main
32767:	from all lookup default
unreachable default
```
![Bukti aktual shigeru — 065-shigeru-09-rusak-shigeru.txt halaman 1](bukti/ss/065-shigeru-09-rusak-shigeru.txt-p01.png)
![Bukti aktual lilith — 066-lilith-09-rusak-lilith.txt halaman 1](bukti/ss/066-lilith-09-rusak-lilith.txt-p01.png)
![Bukti aktual lilith — 069-lilith-09-pulih-lilith.txt halaman 1](bukti/ss/069-lilith-09-pulih-lilith.txt-p01.png)
<details>
<summary>Seluruh SS aktual untuk nomor ini</summary>

**063. lilith — `date; hostname; echo 'PING 192.217.4.83'; ping -c 3 -W 2 192.217.4.83 || exit 41` — exit `0`**

[Output lengkap lilith](bukti/teks/063-lilith-09-sebelum-lilith.txt)

![Bukti aktual lilith — 063-lilith-09-sebelum-lilith.txt halaman 1](bukti/ss/063-lilith-09-sebelum-lilith.txt-p01.png)

**064. shigeru — `cat /proc/sys/net/ipv4/ip_forward; ip -4 route; ip -4 rule; ip -4 route show table 100 2>/dev/null || true` — exit `0`**

[Output lengkap shigeru](bukti/teks/064-shigeru-09-sebelum-shigeru.txt)

![Bukti aktual shigeru — 064-shigeru-09-sebelum-shigeru.txt halaman 1](bukti/ss/064-shigeru-09-sebelum-shigeru.txt-p01.png)

**065. shigeru — `cat /proc/sys/net/ipv4/ip_forward; ip -4 route; ip -4 rule; ip -4 route show table 100 2>/dev/null || true` — exit `0`**

[Output lengkap shigeru](bukti/teks/065-shigeru-09-rusak-shigeru.txt)

![Bukti aktual shigeru — 065-shigeru-09-rusak-shigeru.txt halaman 1](bukti/ss/065-shigeru-09-rusak-shigeru.txt-p01.png)

**066. lilith — `date; hostname; echo 'PING 192.217.4.83'; ping -c 3 -W 2 192.217.4.83 || exit 41` — exit `41`**

[Output lengkap lilith](bukti/teks/066-lilith-09-rusak-lilith.txt)

![Bukti aktual lilith — 066-lilith-09-rusak-lilith.txt halaman 1](bukti/ss/066-lilith-09-rusak-lilith.txt-p01.png)

**067. armisael — `date; hostname; echo 'PING 192.217.4.81'; ping -c 3 -W 2 192.217.4.81 || exit 41` — exit `0`**

[Output lengkap armisael](bukti/teks/067-armisael-09-gateway-tetap-hidup.txt)

![Bukti aktual armisael — 067-armisael-09-gateway-tetap-hidup.txt halaman 1](bukti/ss/067-armisael-09-gateway-tetap-hidup.txt-p01.png)

**068. shigeru — `cat /proc/sys/net/ipv4/ip_forward; ip -4 route; ip -4 rule; ip -4 route show table 100 2>/dev/null || true` — exit `0`**

[Output lengkap shigeru](bukti/teks/068-shigeru-09-pulih-shigeru.txt)

![Bukti aktual shigeru — 068-shigeru-09-pulih-shigeru.txt halaman 1](bukti/ss/068-shigeru-09-pulih-shigeru.txt-p01.png)

**069. lilith — `date; hostname; echo 'PING 192.217.4.83'; ping -c 3 -W 2 192.217.4.83 || exit 41` — exit `0`**

[Output lengkap lilith](bukti/teks/069-lilith-09-pulih-lilith.txt)

![Bukti aktual lilith — 069-lilith-09-pulih-lilith.txt halaman 1](bukti/ss/069-lilith-09-pulih-lilith.txt-p01.png)

**070. armisael — `date; hostname; echo 'PING 192.217.4.74'; ping -c 3 -W 2 192.217.4.74 || exit 41; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `0`**

[Output lengkap armisael](bukti/teks/070-armisael-09-pulih-armisael.txt)

![Bukti aktual armisael — 070-armisael-09-pulih-armisael.txt halaman 1](bukti/ss/070-armisael-09-pulih-armisael.txt-p01.png)

</details>


Gunakan file `break_routing.sh` asli dari asisten. Letakkan di `/root/break_routing.sh` pada Shigeru, lalu jalankan **tanpa membuka isinya**, sesuai instruksi soal. Jangan menggantinya dengan kerusakan buatan sendiri. Bagian diagnosis berikut mengacu pada keadaan yang dapat diperiksa setelah eksekusi.

### Persiapan bukti awal - Lilith

```sh
# CONSOLE: LILITH, SEBELUM SABOTASE
ping -c 3 -W 2 192.217.4.83 2>&1 | tee /root/bukti-m5/09-sebelum-lilith.txt
```

### Jalankan sabotase dan ambil kondisi - Shigeru

```sh
# CONSOLE: SHIGERU
{
    date
    hostname
    ip -4 route
    ip -4 rule show
    cat /proc/sys/net/ipv4/ip_forward
} 2>&1 | tee /root/bukti-m5/09-sebelum-shigeru.txt
sh /root/break_routing.sh
{
    date
    echo 'FORWARDING:'
    cat /proc/sys/net/ipv4/ip_forward
    echo 'MAIN ROUTING TABLE:'
    ip -4 route
    echo 'POLICY ROUTING:'
    ip -4 rule show
    echo 'TABLE 100:'
    ip -4 route show table 100
} 2>&1 | tee /root/bukti-m5/09-rusak-shigeru.txt
```

### Check untuk bukti SS - gejala pada Lilith dan Armisael

```sh
# CONSOLE: LILITH, SESUDAH SABOTASE
ping -c 3 -W 2 192.217.4.83 2>&1 | tee /root/bukti-m5/09-rusak-lilith.txt
```

```sh
# CONSOLE: ARMISAEL, SESUDAH SABOTASE
{
    date
    echo 'GATEWAY SENDIRI MASIH HIDUP:'
    ping -c 3 -W 2 192.217.4.81
    echo 'LILITH TIDAK TERJANGKAU:'
    ping -c 3 -W 2 192.217.4.74
} 2>&1 | tee /root/bukti-m5/09-rusak-armisael.txt
```

### Empat penyebab yang harus diperbaiki

| Temuan pada Shigeru | Dampak | Kondisi benar |
| --- | --- | --- |
| `ip_forward = 0` | Paket yang harus melewati router tidak diteruskan; ping ke alamat gateway sendiri masih dapat dijawab karena masuk lokal | `1` |
| Default via `192.217.4.162 dev eth2` | Default mengarah ke Makoto, sementara default Makoto kembali ke Shigeru; dapat membentuk loop untuk tujuan tanpa rute khusus | Via Gendo `192.217.4.129 dev eth0` |
| `blackhole 192.217.4.72/29` | Paket ke Dogma, termasuk Lilith, sengaja dibuang | Hapus blackhole; Dogma dicapai melalui default ke Gendo |
| `90: ... iif eth1 lookup 100`, dengan `unreachable default` di table 100 | Trafik dari Monolith melalui eth1 diputus oleh policy routing sebelum tabel main diperiksa | Hapus rule sabotase dan kosongkan table 100 milik sabotase |

Mengaktifkan forwarding saja belum menyelesaikan tiga kerusakan lainnya. Sebaliknya, membetulkan default route saja belum menghapus policy routing dan blackhole.

### Perbaikan - hanya Shigeru

```sh
# CONSOLE: SHIGERU
sh /root/shigeru.sh repair-routing
{
    date
    echo 'FORWARDING:'
    cat /proc/sys/net/ipv4/ip_forward
    echo 'MAIN ROUTING TABLE:'
    ip -4 route
    echo 'POLICY ROUTING:'
    ip -4 rule show
    echo 'TABLE 100, HARUS KOSONG:'
    ip -4 route show table 100 2>/dev/null || true
    echo 'RUTE PAKET ARMISAEL KE LILITH:'
    ip -4 route get 192.217.4.74 from 192.217.4.83 iif eth1
} 2>&1 | tee /root/bukti-m5/09-pulih-shigeru.txt
```

Action `repair-routing` menghapus rule priority 90 `iif eth1 lookup 100`, mengosongkan table 100, menghapus blackhole Dogma, menerapkan kembali default ke Gendo dan rute Radar via Makoto, lalu mengaktifkan dan menyimpan forwarding. Implementasinya berada di `/root/shigeru.sh`, hasil generator nomor 2.

### Check untuk bukti SS - pemulihan Lilith dan Armisael

```sh
# CONSOLE: LILITH
ping -c 3 -W 2 192.217.4.83 2>&1 | tee /root/bukti-m5/09-pulih-lilith.txt
```

```sh
# CONSOLE: ARMISAEL
{
    date
    ping -c 3 -W 2 192.217.4.81
    ping -c 3 -W 2 192.217.4.74
    ping -c 3 -W 2 8.8.8.8
} 2>&1 | tee /root/bukti-m5/09-pulih-armisael.txt
```

**Harus terlihat:** Lilith kembali mendapat balasan Armisael; arah balik ke Lilith juga berhasil; semua empat penyebab sudah hilang. `ip rule` kembali pada aturan normal, table 100 kosong, dan default Shigeru menuju Gendo. Ini menuntaskan pemulihan, bukan hanya menutupi satu gejala.

## 10. Sabotase NAT Cage pada Misato dan Gendo

### Hasil pengujian

**Hasil aktual:** Unit-01, Unit-02, dan Unit-00 tetap dapat ping Lilith setelah sabotase, tetapi gagal ke internet. Spy tetap dapat mengakses internet. Perbaikan Misato saja masih membuat Unit-01 gagal (bukti 084), sehingga rule `RETURN` di Gendo juga harus dibuang. Setelah keduanya diperbaiki, ketiga Unit dan Spy kembali berhasil ke Lilith dan internet.

Pada sesi ini, translasi sumber pada topologi internal terjadi di **Gendo**, dari `192.217.4.66` menjadi alamat WAN `192.168.122.79`. Sisi masuk Gendo `eth4` masih melihat sumber Cage asli, sisi keluar `eth8` melihat sumber WAN. NAT1 berada di luar langkah translasi internal ini. Bukti conntrack menunjukkan tuple asli dan tuple balasan; counter MASQUERADE akhir **38 paket / 2772 byte**.
```text
8605: eth8    inet 192.168.122.79/24 brd 192.168.122.255 scope global eth8\       valid_lft forever preferred_lft forever
icmp     1 7 src=192.217.4.66 dst=8.8.8.8 type=8 code=0 id=954 src=8.8.8.8 dst=192.168.122.79 type=0 code=0 id=954 mark=0 use=1
icmp     1 28 src=192.217.4.66 dst=8.8.8.8 type=8 code=0 id=961 src=8.8.8.8 dst=192.168.122.79 type=0 code=0 id=961 mark=0 use=1
   38  2772 MASQUERADE  all  --  *      eth8    192.217.0.0/16       0.0.0.0/0
```
![Bukti aktual unit-01 — 084-unit-01-10-setelah-misato.txt halaman 1](bukti/ss/084-unit-01-10-setelah-misato.txt-p01.png)
![Bukti aktual unit-01 — 089-unit-01-10-pulih-host.txt halaman 1](bukti/ss/089-unit-01-10-pulih-host.txt-p01.png)
![Bukti aktual gendo — 094-gendo-10-bukti-translasi.txt halaman 1](bukti/ss/094-gendo-10-bukti-translasi.txt-p01.png)
[Capture tcpdump internal dan WAN asli](bukti/teks/10-tcpdump-internal-dan-wan.txt).

<details>
<summary>Seluruh SS aktual untuk nomor ini</summary>

**071. unit-01 — `date; hostname; echo 'PING 192.217.4.74'; ping -c 3 -W 2 192.217.4.74 || exit 41; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `0`**

[Output lengkap unit-01](bukti/teks/071-unit-01-10-sebelum-host.txt)

![Bukti aktual unit-01 — 071-unit-01-10-sebelum-host.txt halaman 1](bukti/ss/071-unit-01-10-sebelum-host.txt-p01.png)

**072. spy — `date; hostname; echo 'PING 192.217.4.74'; ping -c 3 -W 2 192.217.4.74 || exit 41; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `0`**

[Output lengkap spy](bukti/teks/072-spy-10-sebelum-host.txt)

![Bukti aktual spy — 072-spy-10-sebelum-host.txt halaman 1](bukti/ss/072-spy-10-sebelum-host.txt-p01.png)

**073. misato — `iptables -t nat -S POSTROUTING; iptables -t nat -nvL POSTROUTING --line-numbers` — exit `0`**

[Output lengkap misato](bukti/teks/073-misato-10-sebelum-router.txt)

![Bukti aktual misato — 073-misato-10-sebelum-router.txt halaman 1](bukti/ss/073-misato-10-sebelum-router.txt-p01.png)

**074. gendo — `iptables -t nat -S POSTROUTING; iptables -t nat -nvL POSTROUTING --line-numbers` — exit `0`**

[Output lengkap gendo](bukti/teks/074-gendo-10-sebelum-router.txt)

![Bukti aktual gendo — 074-gendo-10-sebelum-router.txt halaman 1](bukti/ss/074-gendo-10-sebelum-router.txt-p01.png)

**075. unit-01 — `date; hostname; echo 'PING 192.217.4.74'; ping -c 3 -W 2 192.217.4.74 || exit 41` — exit `0`**

[Output lengkap unit-01](bukti/teks/075-unit-01-10-lilith-tetap-hidup.txt)

![Bukti aktual unit-01 — 075-unit-01-10-lilith-tetap-hidup.txt halaman 1](bukti/ss/075-unit-01-10-lilith-tetap-hidup.txt-p01.png)

**076. unit-01 — `date; hostname; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `41`**

[Output lengkap unit-01](bukti/teks/076-unit-01-10-rusak-pilot.txt)

![Bukti aktual unit-01 — 076-unit-01-10-rusak-pilot.txt halaman 1](bukti/ss/076-unit-01-10-rusak-pilot.txt-p01.png)

**077. unit-02 — `date; hostname; echo 'PING 192.217.4.74'; ping -c 3 -W 2 192.217.4.74 || exit 41` — exit `0`**

[Output lengkap unit-02](bukti/teks/077-unit-02-10-lilith-tetap-hidup.txt)

![Bukti aktual unit-02 — 077-unit-02-10-lilith-tetap-hidup.txt halaman 1](bukti/ss/077-unit-02-10-lilith-tetap-hidup.txt-p01.png)

**078. unit-02 — `date; hostname; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `41`**

[Output lengkap unit-02](bukti/teks/078-unit-02-10-rusak-pilot.txt)

![Bukti aktual unit-02 — 078-unit-02-10-rusak-pilot.txt halaman 1](bukti/ss/078-unit-02-10-rusak-pilot.txt-p01.png)

**079. unit-00 — `date; hostname; echo 'PING 192.217.4.74'; ping -c 3 -W 2 192.217.4.74 || exit 41` — exit `0`**

[Output lengkap unit-00](bukti/teks/079-unit-00-10-lilith-tetap-hidup.txt)

![Bukti aktual unit-00 — 079-unit-00-10-lilith-tetap-hidup.txt halaman 1](bukti/ss/079-unit-00-10-lilith-tetap-hidup.txt-p01.png)

**080. unit-00 — `date; hostname; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `41`**

[Output lengkap unit-00](bukti/teks/080-unit-00-10-rusak-pilot.txt)

![Bukti aktual unit-00 — 080-unit-00-10-rusak-pilot.txt halaman 1](bukti/ss/080-unit-00-10-rusak-pilot.txt-p01.png)

**081. spy — `date; hostname; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `0`**

[Output lengkap spy](bukti/teks/081-spy-10-spy-tetap-hidup.txt)

![Bukti aktual spy — 081-spy-10-spy-tetap-hidup.txt halaman 1](bukti/ss/081-spy-10-spy-tetap-hidup.txt-p01.png)

**082. misato — `iptables -t nat -S POSTROUTING; iptables -t nat -nvL POSTROUTING --line-numbers` — exit `0`**

[Output lengkap misato](bukti/teks/082-misato-10-rusak-router.txt)

![Bukti aktual misato — 082-misato-10-rusak-router.txt halaman 1](bukti/ss/082-misato-10-rusak-router.txt-p01.png)

**083. gendo — `iptables -t nat -S POSTROUTING; iptables -t nat -nvL POSTROUTING --line-numbers` — exit `0`**

[Output lengkap gendo](bukti/teks/083-gendo-10-rusak-router.txt)

![Bukti aktual gendo — 083-gendo-10-rusak-router.txt halaman 1](bukti/ss/083-gendo-10-rusak-router.txt-p01.png)

**084. unit-01 — `date; hostname; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `41`**

[Output lengkap unit-01](bukti/teks/084-unit-01-10-setelah-misato.txt)

![Bukti aktual unit-01 — 084-unit-01-10-setelah-misato.txt halaman 1](bukti/ss/084-unit-01-10-setelah-misato.txt-p01.png)

**085. misato — `iptables -t nat -S POSTROUTING; iptables -t nat -nvL POSTROUTING --line-numbers` — exit `0`**

[Output lengkap misato](bukti/teks/085-misato-10-setelah-misato-router.txt)

![Bukti aktual misato — 085-misato-10-setelah-misato-router.txt halaman 1](bukti/ss/085-misato-10-setelah-misato-router.txt-p01.png)

**086. gendo — `iptables -t nat -S POSTROUTING; iptables -t nat -nvL POSTROUTING --line-numbers` — exit `0`**

[Output lengkap gendo](bukti/teks/086-gendo-10-setelah-misato-router.txt)

![Bukti aktual gendo — 086-gendo-10-setelah-misato-router.txt halaman 1](bukti/ss/086-gendo-10-setelah-misato-router.txt-p01.png)

**087. misato — `iptables -t nat -S POSTROUTING; iptables -t nat -nvL POSTROUTING --line-numbers` — exit `0`**

[Output lengkap misato](bukti/teks/087-misato-10-pulih-router.txt)

![Bukti aktual misato — 087-misato-10-pulih-router.txt halaman 1](bukti/ss/087-misato-10-pulih-router.txt-p01.png)

**088. gendo — `iptables -t nat -S POSTROUTING; iptables -t nat -nvL POSTROUTING --line-numbers` — exit `0`**

[Output lengkap gendo](bukti/teks/088-gendo-10-pulih-router.txt)

![Bukti aktual gendo — 088-gendo-10-pulih-router.txt halaman 1](bukti/ss/088-gendo-10-pulih-router.txt-p01.png)

**089. unit-01 — `date; hostname; echo 'PING 192.217.4.74'; ping -c 3 -W 2 192.217.4.74 || exit 41; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `0`**

[Output lengkap unit-01](bukti/teks/089-unit-01-10-pulih-host.txt)

![Bukti aktual unit-01 — 089-unit-01-10-pulih-host.txt halaman 1](bukti/ss/089-unit-01-10-pulih-host.txt-p01.png)

**090. unit-02 — `date; hostname; echo 'PING 192.217.4.74'; ping -c 3 -W 2 192.217.4.74 || exit 41; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `0`**

[Output lengkap unit-02](bukti/teks/090-unit-02-10-pulih-host.txt)

![Bukti aktual unit-02 — 090-unit-02-10-pulih-host.txt halaman 1](bukti/ss/090-unit-02-10-pulih-host.txt-p01.png)

**091. unit-00 — `date; hostname; echo 'PING 192.217.4.74'; ping -c 3 -W 2 192.217.4.74 || exit 41; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `0`**

[Output lengkap unit-00](bukti/teks/091-unit-00-10-pulih-host.txt)

![Bukti aktual unit-00 — 091-unit-00-10-pulih-host.txt halaman 1](bukti/ss/091-unit-00-10-pulih-host.txt-p01.png)

**092. spy — `date; hostname; echo 'PING 192.217.4.74'; ping -c 3 -W 2 192.217.4.74 || exit 41; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `0`**

[Output lengkap spy](bukti/teks/092-spy-10-pulih-host.txt)

![Bukti aktual spy — 092-spy-10-pulih-host.txt halaman 1](bukti/ss/092-spy-10-pulih-host.txt-p01.png)

**093. unit-01 — `date; hostname; echo 'PING 8.8.8.8'; ping -c 3 -W 2 8.8.8.8 || exit 41` — exit `0`**

[Output lengkap unit-01](bukti/teks/093-unit-01-10-pulih-unit01-terakhir.txt)

![Bukti aktual unit-01 — 093-unit-01-10-pulih-unit01-terakhir.txt halaman 1](bukti/ss/093-unit-01-10-pulih-unit01-terakhir.txt-p01.png)

**094. gendo — `ip -4 -o addr show dev eth8; conntrack -L -p icmp -s 192.217.4.66 -d 8.8.8.8; iptables -t nat -nvL POSTROUTING` — exit `0`**

[Output lengkap gendo](bukti/teks/094-gendo-10-bukti-translasi.txt)

![Bukti aktual gendo — 094-gendo-10-bukti-translasi.txt halaman 1](bukti/ss/094-gendo-10-bukti-translasi.txt-p01.png)

</details>


Gunakan file **`break_nat.sh` yang sama** pada `/root/break_nat.sh` di kedua router. Jalankan di Misato dan Gendo, tanpa membuka isinya saat pelaksanaan. Jangan menambahkan SNAT/MASQUERADE baru pada router lain sebagai jalan pintas.

### Persiapan alat - Misato, sebelum sabotase

```sh
# CONSOLE: MISATO, SAAT INTERNET MASIH BERFUNGSI
sh /root/misato.sh tools
```

Gendo sudah memiliki `conntrack` dan `tcpdump` dari nomor 4. Alat harus tersedia dahulu agar pemasangannya tidak terhalang setelah sabotase.

### Bukti normal - Unit-01 dan Spy

```sh
# CONSOLE: UNIT-01, LALU ULANGI DI SPY
mkdir -p /root/bukti-m5
{
    date
    hostname
    ping -c 3 -W 2 192.217.4.74
    ping -c 3 -W 2 8.8.8.8
} 2>&1 | tee /root/bukti-m5/10-sebelum-host.txt
```

### Simpan keadaan dan jalankan sabotase - kedua router

Jalankan blok ini di **Misato**, lalu ulangi di **Gendo**. File yang dipakai harus sama.

```sh
# CONSOLE: MISATO, LALU GENDO
{
    date
    hostname
    iptables -t nat -S
    iptables -S
} 2>&1 | tee /root/bukti-m5/10-sebelum-router.txt
iptables-save > /root/bukti-m5/10-sebelum.rules
sh /root/break_nat.sh
# Hapus state koneksi uji Cage yang lama agar pengujian memakai aturan baru.
sh "/root/$(cat /root/geofront-role).sh" clear-cage
{
    date
    hostname
    iptables -t nat -S POSTROUTING
    iptables -t nat -nvL POSTROUTING --line-numbers
} 2>&1 | tee /root/bukti-m5/10-rusak-router.txt
```

Kondisi **Cage = `192.217.4.64/29`** pada VLSM panduan cocok dengan nilai default script sabotase. Tidak perlu mengubah file sabotase atau menyetel variabel CAGE tambahan.

### Check untuk bukti SS - Unit-01, Unit-02, Unit-00

```sh
# CONSOLE: MASING-MASING UNIT-01, UNIT-02, UNIT-00
{
    date
    hostname
    echo 'LILITH MASIH BISA:'
    ping -c 3 -W 2 192.217.4.74
    echo 'INTERNET CAGE GAGAL:'
    ping -c 3 -W 2 8.8.8.8
} 2>&1 | tee /root/bukti-m5/10-rusak-pilot.txt
```

```sh
# CONSOLE: SPY
ping -c 3 -W 2 8.8.8.8 2>&1 | tee /root/bukti-m5/10-spy-tetap-berhasil.txt
```

### Dua penyebab yang berdiri sendiri

| Router | Temuan yang diperiksa dengan `iptables -t nat -S` | Akibat |
| --- | --- | --- |
| Misato | `-s 192.217.4.64/29 ! -d 192.217.0.0/16 -o eth0 -j SNAT --to-source 172.31.99.1` | Source internet Cage diubah ke alamat yang bukan prefix internal. Dengan firewall nomor 5, koneksi baru ini tidak mendapat izin FORWARD ke WAN di Gendo; juga tidak cocok dengan source rule MASQUERADE prefix internal |
| Gendo | `-s 192.217.4.64/29 -o eth8 -j RETURN` pada awal POSTROUTING | Ketika source Cage masih asli, RETURN menghentikan penelusuran chain sebelum MASQUERADE; sumber tidak diterjemahkan ke WAN |

**Mengapa Cage gagal tetapi Intel tidak?** Semua pilot melewati Misato dan bersumber dari subnet Cage. Spy berada pada subnet Intel `192.217.4.100/30`, melalui Kaji. Spy tidak melewati Misato dan tidak cocok dengan source Cage pada rule RETURN Gendo. Ping Cage ke Lilith tetap normal karena tujuan Lilith berada dalam prefix internal; rule SNAT Misato memakai syarat **`! -d 192.217.0.0/16`**.

Saat kedua sabotase masih aktif, counter RETURN Cage pada Gendo **boleh tetap 0**: source sudah berubah menjadi `172.31.99.1` di Misato dan dapat dibuang filter Gendo sebelum POSTROUTING. Jangan menyimpulkan rule RETURN aman hanya karena counternya belum naik.

### Perbaikan tahap A - hapus SNAT salah di Misato

```sh
# CONSOLE: MISATO
sh /root/misato.sh repair-nat
iptables -t nat -S POSTROUTING
iptables -t nat -nvL POSTROUTING --line-numbers
```

Action ini hanya menghapus rule SNAT sabotase yang tepat dan state uji Cage. Misato tidak diberi NAT baru.

```sh
# CONSOLE: GENDO, SEBELUM UJI ANTARA
sh /root/gendo.sh clear-cage
```

```sh
# CONSOLE: UNIT-01, UJI ANTARA; MASIH BOLEH GAGAL KARENA RETURN GENDO
ping -c 3 -W 2 8.8.8.8 2>&1 | tee /root/bukti-m5/10-setelah-perbaikan-misato.txt
```

```sh
# CONSOLE: GENDO, SESUDAH UJI ANTARA
iptables -t nat -nvL POSTROUTING --line-numbers 2>&1 | tee /root/bukti-m5/10-return-terbukti.txt
```

**Harus terlihat:** SNAT salah sudah hilang di Misato. Source asli Unit-01 kini mencapai Gendo, sehingga counter RETURN Cage dapat naik dan menunjukkan masalah kedua.

### Perbaikan tahap B - hapus RETURN di Gendo, pertahankan MASQUERADE

```sh
# CONSOLE: GENDO
sh /root/gendo.sh repair-nat
{
    date
    iptables -t nat -S POSTROUTING
    iptables -t nat -nvL POSTROUTING --line-numbers
    iptables -S
} 2>&1 | tee /root/bukti-m5/10-pulih-gendo.txt
```

Action ini menghapus seluruh duplikat rule RETURN sabotase yang sama, memastikan MASQUERADE prefix internal ke eth8 tetap ada tepat dari konfigurasi panduan, dan menghapus state koneksi uji lama. Policy INPUT/FORWARD DROP tetap berlaku. Penghapusan rule NAT saja tidak selalu langsung mengubah pemetaan aliran yang sudah tercatat di conntrack; karena itu state uji Cage dibersihkan secara khusus.

### Check untuk bukti SS - Unit-01, Unit-02, Unit-00, dan Spy

```sh
# CONSOLE: UNIT-01; ULANGI DI UNIT-02, UNIT-00, DAN SPY
{
    date
    hostname
    ip -4 route
    ping -c 3 -W 2 192.217.4.74
    ping -c 3 -W 2 8.8.8.8
    ping -c 3 -W 2 deb.debian.org
} 2>&1 | tee /root/bukti-m5/10-pulih-host.txt
```

**Harus terlihat:** pilot kembali bisa ping internet, Spy tetap berhasil, dan antar-LAN tetap normal.

### Buktikan router yang menerjemahkan source - capture Gendo

Buka dua console Gendo jika tersedia. Jalankan capture **sebelum** ping Unit-01. Jika hanya satu console, lakukan capture eth4, ping dari console Unit-01, lalu ulangi dengan capture eth8.

```sh
# CONSOLE GENDO A; SISI DARI MISATO
# Otomatis berhenti setelah 4 paket ICMP uji terlihat.
tcpdump -nn -l -i eth4 -c 4 'icmp and host 8.8.8.8' 2>&1 | tee /root/bukti-m5/10-capture-internal.txt
```

```sh
# CONSOLE GENDO B; SISI KELUAR NAT1
# Gunakan Ctrl+C jika paket uji tidak muncul, lalu periksa konektivitas.
tcpdump -nn -l -i eth8 -c 4 'icmp and host 8.8.8.8' 2>&1 | tee /root/bukti-m5/10-capture-wan.txt
```

```sh
# CONSOLE: UNIT-01, KETIKA CAPTURE GENDO SUDAH BERJALAN
ping -c 3 -W 2 8.8.8.8
```

```sh
# CONSOLE: GENDO, SESUDAH CAPTURE/UJI
{
    date
    ip -4 addr show eth8
    iptables -t nat -nvL POSTROUTING --line-numbers
    conntrack -L -p icmp -s 192.217.4.66 -d 8.8.8.8
} 2>&1 | tee /root/bukti-m5/10-bukti-translasi.txt
```

**Harus terlihat:** pada Gendo eth4, echo request masih bersumber dari **`192.217.4.66`**. Pada Gendo eth8, echo request bersumber dari **IP DHCP WAN Gendo** saat itu. Jadi, di dalam topologi Geofront, source diterjemahkan **di Gendo, chain nat/POSTROUTING dengan MASQUERADE**. Misato hanya merutekan. NAT1 di luar Gendo dapat melakukan translasi lanjutan milik jaringan GNS3; yang dikonfigurasi praktikan tetap hanya NAT Gendo.

## Lampiran konfigurasi dan bukti

- [Rute statis lengkap per router](scripts/RUTE-AKTUAL.md).
- [42 script mandiri per node](scripts/), termasuk tiga script MAGI dengan netcat-traditional.
- [Indeks pengujian dan seluruh SS](bukti/INDEX.md).
- [Checksum gambar dan output teks](bukti/SHA256SUMS.txt).
- [Pemetaan 59 koneksi beserta interface aktual](bukti/asli/ports-aktual.txt).

File gambar ditautkan memakai path relatif sehingga tampil bersama README di repository. Folder `assets`, `bukti`, `scripts`, dan `sabotase` harus tetap berada pada tingkat yang sama dengan `README.md`.
