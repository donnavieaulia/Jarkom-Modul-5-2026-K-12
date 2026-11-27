# Indeks bukti pengujian K12

108 rekaman pengujian dan 119 SS aktual. Seluruh checksum sesuai sumber asli.

Nomor 7 menggunakan bukti **ALIGN7** sebagai kondisi akhir: ketiga MAGI memiliki iptables dan netcat-traditional, serta empat pesan baru berhasil diterima. Pengujian ALL nomor 7 mencatat kondisi sebelum penyesuaian paket.

Lima exit `41` pada ALL-066, ALL-076, ALL-078, ALL-080, dan ALL-084 adalah hasil pengujian gangguan yang diminta soal. Pengujian setelah pemulihan berhasil. Seluruh 14 rekaman ALIGN7 berstatus exit 0.

## Nomor 7 setelah perbaikan

| Bukti | Node | Pengujian | Exit | Output | Gambar |
| --- | --- | --- | --- | --- | --- |
| ALIGN7-001 | magi-casper | `001-magi-casper-07-sebelum-paket.txt` | 0 | [Teks](align7/teks/001-magi-casper-07-sebelum-paket.txt) | [SS 1](align7/ss/001-magi-casper-07-sebelum-paket.txt-p01.png) |
| ALIGN7-002 | magi-casper | `002-magi-casper-07-paket-dan-listener-traditional.txt` | 0 | [Teks](align7/teks/002-magi-casper-07-paket-dan-listener-traditional.txt) | [SS 1](align7/ss/002-magi-casper-07-paket-dan-listener-traditional.txt-p01.png) |
| ALIGN7-003 | magi-balthasar | `003-magi-balthasar-07-sebelum-paket.txt` | 0 | [Teks](align7/teks/003-magi-balthasar-07-sebelum-paket.txt) | [SS 1](align7/ss/003-magi-balthasar-07-sebelum-paket.txt-p01.png) |
| ALIGN7-004 | magi-balthasar | `004-magi-balthasar-07-paket-dan-listener-traditional.txt` | 0 | [Teks](align7/teks/004-magi-balthasar-07-paket-dan-listener-traditional.txt) | [SS 1](align7/ss/004-magi-balthasar-07-paket-dan-listener-traditional.txt-p01.png) |
| ALIGN7-005 | magi-melchior | `005-magi-melchior-07-sebelum-paket.txt` | 0 | [Teks](align7/teks/005-magi-melchior-07-sebelum-paket.txt) | [SS 1](align7/ss/005-magi-melchior-07-sebelum-paket.txt-p01.png) |
| ALIGN7-006 | magi-melchior | `006-magi-melchior-07-paket-dan-listener-traditional.txt` | 0 | [Teks](align7/teks/006-magi-melchior-07-paket-dan-listener-traditional.txt) | [SS 1](align7/ss/006-magi-melchior-07-paket-dan-listener-traditional.txt-p01.png) |
| ALIGN7-007 | lilith | `007-lilith-07-kirim-magi-casper-5000.txt` | 0 | [Teks](align7/teks/007-lilith-07-kirim-magi-casper-5000.txt) | [SS 1](align7/ss/007-lilith-07-kirim-magi-casper-5000.txt-p01.png) |
| ALIGN7-008 | magi-casper | `008-magi-casper-07-terima-5000.txt` | 0 | [Teks](align7/teks/008-magi-casper-07-terima-5000.txt) | [SS 1](align7/ss/008-magi-casper-07-terima-5000.txt-p01.png) |
| ALIGN7-009 | lilith | `009-lilith-07-kirim-magi-balthasar-5000.txt` | 0 | [Teks](align7/teks/009-lilith-07-kirim-magi-balthasar-5000.txt) | [SS 1](align7/ss/009-lilith-07-kirim-magi-balthasar-5000.txt-p01.png) |
| ALIGN7-010 | magi-balthasar | `010-magi-balthasar-07-terima-5000.txt` | 0 | [Teks](align7/teks/010-magi-balthasar-07-terima-5000.txt) | [SS 1](align7/ss/010-magi-balthasar-07-terima-5000.txt-p01.png) |
| ALIGN7-011 | lilith | `011-lilith-07-kirim-magi-melchior-5000.txt` | 0 | [Teks](align7/teks/011-lilith-07-kirim-magi-melchior-5000.txt) | [SS 1](align7/ss/011-lilith-07-kirim-magi-melchior-5000.txt-p01.png) |
| ALIGN7-012 | magi-melchior | `012-magi-melchior-07-terima-5000.txt` | 0 | [Teks](align7/teks/012-magi-melchior-07-terima-5000.txt) | [SS 1](align7/ss/012-magi-melchior-07-terima-5000.txt-p01.png) |
| ALIGN7-013 | lilith | `013-lilith-07-kirim-magi-balthasar-5001.txt` | 0 | [Teks](align7/teks/013-lilith-07-kirim-magi-balthasar-5001.txt) | [SS 1](align7/ss/013-lilith-07-kirim-magi-balthasar-5001.txt-p01.png) |
| ALIGN7-014 | magi-balthasar | `014-magi-balthasar-07-terima-5001.txt` | 0 | [Teks](align7/teks/014-magi-balthasar-07-terima-5001.txt) | [SS 1](align7/ss/014-magi-balthasar-07-terima-5001.txt-p01.png) |

## Pengujian sesi utama

| Bukti | Node | Pengujian | Exit | Output | Gambar |
| --- | --- | --- | --- | --- | --- |
| ALL-001 | gendo | `001-gendo-02-router-link.txt` | 0 | [Teks](teks/001-gendo-02-router-link.txt) | [SS 1](ss/001-gendo-02-router-link.txt-p01.png) · [SS 2](ss/001-gendo-02-router-link.txt-p02.png) · [SS 3](ss/001-gendo-02-router-link.txt-p03.png) · [SS 4](ss/001-gendo-02-router-link.txt-p04.png) |
| ALL-002 | yui | `002-yui-02-router-link.txt` | 0 | [Teks](teks/002-yui-02-router-link.txt) | [SS 1](ss/002-yui-02-router-link.txt-p01.png) · [SS 2](ss/002-yui-02-router-link.txt-p02.png) |
| ALL-003 | hikari | `003-hikari-02-router-link.txt` | 0 | [Teks](teks/003-hikari-02-router-link.txt) | [SS 1](ss/003-hikari-02-router-link.txt-p01.png) · [SS 2](ss/003-hikari-02-router-link.txt-p02.png) |
| ALL-004 | asuka | `004-asuka-02-router-link.txt` | 0 | [Teks](teks/004-asuka-02-router-link.txt) | [SS 1](ss/004-asuka-02-router-link.txt-p01.png) · [SS 2](ss/004-asuka-02-router-link.txt-p02.png) |
| ALL-005 | kaji | `005-kaji-02-router-link.txt` | 0 | [Teks](teks/005-kaji-02-router-link.txt) | [SS 1](ss/005-kaji-02-router-link.txt-p01.png) |
| ALL-006 | misato | `006-misato-02-router-link.txt` | 0 | [Teks](teks/006-misato-02-router-link.txt) | [SS 1](ss/006-misato-02-router-link.txt-p01.png) |
| ALL-007 | shigeru | `007-shigeru-02-router-link.txt` | 0 | [Teks](teks/007-shigeru-02-router-link.txt) | [SS 1](ss/007-shigeru-02-router-link.txt-p01.png) · [SS 2](ss/007-shigeru-02-router-link.txt-p02.png) |
| ALL-008 | fuyutsuki | `008-fuyutsuki-02-router-link.txt` | 0 | [Teks](teks/008-fuyutsuki-02-router-link.txt) | [SS 1](ss/008-fuyutsuki-02-router-link.txt-p01.png) · [SS 2](ss/008-fuyutsuki-02-router-link.txt-p02.png) |
| ALL-009 | rei | `009-rei-02-router-link.txt` | 0 | [Teks](teks/009-rei-02-router-link.txt) | [SS 1](ss/009-rei-02-router-link.txt-p01.png) |
| ALL-010 | mari | `010-mari-02-router-link.txt` | 0 | [Teks](teks/010-mari-02-router-link.txt) | [SS 1](ss/010-mari-02-router-link.txt-p01.png) |
| ALL-011 | shinji | `011-shinji-02-router-link.txt` | 0 | [Teks](teks/011-shinji-02-router-link.txt) | [SS 1](ss/011-shinji-02-router-link.txt-p01.png) |
| ALL-012 | kaworu | `012-kaworu-02-router-link.txt` | 0 | [Teks](teks/012-kaworu-02-router-link.txt) | [SS 1](ss/012-kaworu-02-router-link.txt-p01.png) |
| ALL-013 | kensuke | `013-kensuke-02-router-link.txt` | 0 | [Teks](teks/013-kensuke-02-router-link.txt) | [SS 1](ss/013-kensuke-02-router-link.txt-p01.png) |
| ALL-014 | ritsuko | `014-ritsuko-02-router-link.txt` | 0 | [Teks](teks/014-ritsuko-02-router-link.txt) | [SS 1](ss/014-ritsuko-02-router-link.txt-p01.png) |
| ALL-015 | makoto | `015-makoto-02-router-link.txt` | 0 | [Teks](teks/015-makoto-02-router-link.txt) | [SS 1](ss/015-makoto-02-router-link.txt-p01.png) |
| ALL-016 | maya | `016-maya-02-router-link.txt` | 0 | [Teks](teks/016-maya-02-router-link.txt) | [SS 1](ss/016-maya-02-router-link.txt-p01.png) |
| ALL-017 | toji | `017-toji-02-router-link.txt` | 0 | [Teks](teks/017-toji-02-router-link.txt) | [SS 1](ss/017-toji-02-router-link.txt-p01.png) |
| ALL-018 | armisael | `018-armisael-03-armisael.txt` | 0 | [Teks](teks/018-armisael-03-armisael.txt) | [SS 1](ss/018-armisael-03-armisael.txt-p01.png) · [SS 2](ss/018-armisael-03-armisael.txt-p02.png) |
| ALL-019 | armisael | `019-armisael-04-internet.txt` | 0 | [Teks](teks/019-armisael-04-internet.txt) | [SS 1](ss/019-armisael-04-internet.txt-p01.png) |
| ALL-020 | lilith | `020-lilith-04-internet.txt` | 0 | [Teks](teks/020-lilith-04-internet.txt) | [SS 1](ss/020-lilith-04-internet.txt-p01.png) |
| ALL-021 | gendo | `021-gendo-04-nat.txt` | 0 | [Teks](teks/021-gendo-04-nat.txt) | [SS 1](ss/021-gendo-04-nat.txt-p01.png) |
| ALL-022 | armisael | `022-armisael-05-armisael.txt` | 0 | [Teks](teks/022-armisael-05-armisael.txt) | [SS 1](ss/022-armisael-05-armisael.txt-p01.png) · [SS 2](ss/022-armisael-05-armisael.txt-p02.png) |
| ALL-023 | gendo | `023-gendo-05-firewall.txt` | 0 | [Teks](teks/023-gendo-05-firewall.txt) | [SS 1](ss/023-gendo-05-firewall.txt-p01.png) · [SS 2](ss/023-gendo-05-firewall.txt-p02.png) |
| ALL-024 | quarters | `024-quarters-06-host-gateway.txt` | 0 | [Teks](teks/024-quarters-06-host-gateway.txt) | [SS 1](ss/024-quarters-06-host-gateway.txt-p01.png) |
| ALL-025 | comm-net | `025-comm-net-06-host-gateway.txt` | 0 | [Teks](teks/025-comm-net-06-host-gateway.txt) | [SS 1](ss/025-comm-net-06-host-gateway.txt-p01.png) |
| ALL-026 | hangar-crew | `026-hangar-crew-06-host-gateway.txt` | 0 | [Teks](teks/026-hangar-crew-06-host-gateway.txt) | [SS 1](ss/026-hangar-crew-06-host-gateway.txt-p01.png) |
| ALL-027 | sachiel | `027-sachiel-06-host-gateway.txt` | 0 | [Teks](teks/027-sachiel-06-host-gateway.txt) | [SS 1](ss/027-sachiel-06-host-gateway.txt-p01.png) |
| ALL-028 | medic-bay | `028-medic-bay-06-host-gateway.txt` | 0 | [Teks](teks/028-medic-bay-06-host-gateway.txt) | [SS 1](ss/028-medic-bay-06-host-gateway.txt-p01.png) |
| ALL-029 | pen-pen | `029-pen-pen-06-host-gateway.txt` | 0 | [Teks](teks/029-pen-pen-06-host-gateway.txt) | [SS 1](ss/029-pen-pen-06-host-gateway.txt-p01.png) |
| ALL-030 | relay-node | `030-relay-node-06-host-gateway.txt` | 0 | [Teks](teks/030-relay-node-06-host-gateway.txt) | [SS 1](ss/030-relay-node-06-host-gateway.txt-p01.png) |
| ALL-031 | garden-staff | `031-garden-staff-06-host-gateway.txt` | 0 | [Teks](teks/031-garden-staff-06-host-gateway.txt) | [SS 1](ss/031-garden-staff-06-host-gateway.txt-p01.png) |
| ALL-032 | dock-crew | `032-dock-crew-06-host-gateway.txt` | 0 | [Teks](teks/032-dock-crew-06-host-gateway.txt) | [SS 1](ss/032-dock-crew-06-host-gateway.txt-p01.png) |
| ALL-033 | entry-plug | `033-entry-plug-06-host-gateway.txt` | 0 | [Teks](teks/033-entry-plug-06-host-gateway.txt) | [SS 1](ss/033-entry-plug-06-host-gateway.txt-p01.png) |
| ALL-034 | dummy-plug | `034-dummy-plug-06-host-gateway.txt` | 0 | [Teks](teks/034-dummy-plug-06-host-gateway.txt) | [SS 1](ss/034-dummy-plug-06-host-gateway.txt-p01.png) |
| ALL-035 | magi-casper | `035-magi-casper-06-host-gateway.txt` | 0 | [Teks](teks/035-magi-casper-06-host-gateway.txt) | [SS 1](ss/035-magi-casper-06-host-gateway.txt-p01.png) |
| ALL-036 | magi-balthasar | `036-magi-balthasar-06-host-gateway.txt` | 0 | [Teks](teks/036-magi-balthasar-06-host-gateway.txt) | [SS 1](ss/036-magi-balthasar-06-host-gateway.txt-p01.png) |
| ALL-037 | magi-melchior | `037-magi-melchior-06-host-gateway.txt` | 0 | [Teks](teks/037-magi-melchior-06-host-gateway.txt) | [SS 1](ss/037-magi-melchior-06-host-gateway.txt-p01.png) |
| ALL-038 | unit-01 | `038-unit-01-06-host-gateway.txt` | 0 | [Teks](teks/038-unit-01-06-host-gateway.txt) | [SS 1](ss/038-unit-01-06-host-gateway.txt-p01.png) |
| ALL-039 | unit-02 | `039-unit-02-06-host-gateway.txt` | 0 | [Teks](teks/039-unit-02-06-host-gateway.txt) | [SS 1](ss/039-unit-02-06-host-gateway.txt-p01.png) |
| ALL-040 | unit-00 | `040-unit-00-06-host-gateway.txt` | 0 | [Teks](teks/040-unit-00-06-host-gateway.txt) | [SS 1](ss/040-unit-00-06-host-gateway.txt-p01.png) |
| ALL-041 | lilith | `041-lilith-06-host-gateway.txt` | 0 | [Teks](teks/041-lilith-06-host-gateway.txt) | [SS 1](ss/041-lilith-06-host-gateway.txt-p01.png) |
| ALL-042 | adam | `042-adam-06-host-gateway.txt` | 0 | [Teks](teks/042-adam-06-host-gateway.txt) | [SS 1](ss/042-adam-06-host-gateway.txt-p01.png) |
| ALL-043 | zeruel | `043-zeruel-06-host-gateway.txt` | 0 | [Teks](teks/043-zeruel-06-host-gateway.txt) | [SS 1](ss/043-zeruel-06-host-gateway.txt-p01.png) |
| ALL-044 | armisael | `044-armisael-06-host-gateway.txt` | 0 | [Teks](teks/044-armisael-06-host-gateway.txt) | [SS 1](ss/044-armisael-06-host-gateway.txt-p01.png) |
| ALL-045 | radar-array | `045-radar-array-06-host-gateway.txt` | 0 | [Teks](teks/045-radar-array-06-host-gateway.txt) | [SS 1](ss/045-radar-array-06-host-gateway.txt-p01.png) |
| ALL-046 | archive-vault | `046-archive-vault-06-host-gateway.txt` | 0 | [Teks](teks/046-archive-vault-06-host-gateway.txt) | [SS 1](ss/046-archive-vault-06-host-gateway.txt-p01.png) |
| ALL-047 | spy | `047-spy-06-host-gateway.txt` | 0 | [Teks](teks/047-spy-06-host-gateway.txt) | [SS 1](ss/047-spy-06-host-gateway.txt-p01.png) |
| ALL-048 | tokyo3-core | `048-tokyo3-core-06-host-gateway.txt` | 0 | [Teks](teks/048-tokyo3-core-06-host-gateway.txt) | [SS 1](ss/048-tokyo3-core-06-host-gateway.txt-p01.png) |
| ALL-049 | unit-01 | `049-unit-01-06-unit-01-setelah-restart.txt` | 0 | [Teks](teks/049-unit-01-06-unit-01-setelah-restart.txt) | [SS 1](ss/049-unit-01-06-unit-01-setelah-restart.txt-p01.png) |
| ALL-050 | lilith | `050-lilith-07-kirim-magi-casper-5000.txt` | 0 | [Teks](teks/050-lilith-07-kirim-magi-casper-5000.txt) | [SS 1](ss/050-lilith-07-kirim-magi-casper-5000.txt-p01.png) |
| ALL-051 | magi-casper | `051-magi-casper-07-terima-5000.txt` | 0 | [Teks](teks/051-magi-casper-07-terima-5000.txt) | [SS 1](ss/051-magi-casper-07-terima-5000.txt-p01.png) |
| ALL-052 | lilith | `052-lilith-07-kirim-magi-balthasar-5000.txt` | 0 | [Teks](teks/052-lilith-07-kirim-magi-balthasar-5000.txt) | [SS 1](ss/052-lilith-07-kirim-magi-balthasar-5000.txt-p01.png) |
| ALL-053 | magi-balthasar | `053-magi-balthasar-07-terima-5000.txt` | 0 | [Teks](teks/053-magi-balthasar-07-terima-5000.txt) | [SS 1](ss/053-magi-balthasar-07-terima-5000.txt-p01.png) |
| ALL-054 | lilith | `054-lilith-07-kirim-magi-melchior-5000.txt` | 0 | [Teks](teks/054-lilith-07-kirim-magi-melchior-5000.txt) | [SS 1](ss/054-lilith-07-kirim-magi-melchior-5000.txt-p01.png) |
| ALL-055 | magi-melchior | `055-magi-melchior-07-terima-5000.txt` | 0 | [Teks](teks/055-magi-melchior-07-terima-5000.txt) | [SS 1](ss/055-magi-melchior-07-terima-5000.txt-p01.png) |
| ALL-056 | lilith | `056-lilith-07-kirim-magi-balthasar-5001.txt` | 0 | [Teks](teks/056-lilith-07-kirim-magi-balthasar-5001.txt) | [SS 1](ss/056-lilith-07-kirim-magi-balthasar-5001.txt-p01.png) |
| ALL-057 | magi-balthasar | `057-magi-balthasar-07-terima-5001.txt` | 0 | [Teks](teks/057-magi-balthasar-07-terima-5001.txt) | [SS 1](ss/057-magi-balthasar-07-terima-5001.txt-p01.png) |
| ALL-058 | lilith | `058-lilith-08-banner-192.217.3.195-80.txt` | 0 | [Teks](teks/058-lilith-08-banner-192.217.3.195-80.txt) | [SS 1](ss/058-lilith-08-banner-192.217.3.195-80.txt-p01.png) |
| ALL-059 | lilith | `059-lilith-08-banner-192.217.4.106-80.txt` | 0 | [Teks](teks/059-lilith-08-banner-192.217.4.106-80.txt) | [SS 1](ss/059-lilith-08-banner-192.217.4.106-80.txt-p01.png) |
| ALL-060 | lilith | `060-lilith-08-banner-192.217.4.106-8080.txt` | 0 | [Teks](teks/060-lilith-08-banner-192.217.4.106-8080.txt) | [SS 1](ss/060-lilith-08-banner-192.217.4.106-8080.txt-p01.png) |
| ALL-061 | lilith | `061-lilith-08-port22-192.217.3.195.txt` | 0 | [Teks](teks/061-lilith-08-port22-192.217.3.195.txt) | [SS 1](ss/061-lilith-08-port22-192.217.3.195.txt-p01.png) |
| ALL-062 | lilith | `062-lilith-08-port22-192.217.4.106.txt` | 0 | [Teks](teks/062-lilith-08-port22-192.217.4.106.txt) | [SS 1](ss/062-lilith-08-port22-192.217.4.106.txt-p01.png) |
| ALL-063 | lilith | `063-lilith-09-sebelum-lilith.txt` | 0 | [Teks](teks/063-lilith-09-sebelum-lilith.txt) | [SS 1](ss/063-lilith-09-sebelum-lilith.txt-p01.png) |
| ALL-064 | shigeru | `064-shigeru-09-sebelum-shigeru.txt` | 0 | [Teks](teks/064-shigeru-09-sebelum-shigeru.txt) | [SS 1](ss/064-shigeru-09-sebelum-shigeru.txt-p01.png) |
| ALL-065 | shigeru | `065-shigeru-09-rusak-shigeru.txt` | 0 | [Teks](teks/065-shigeru-09-rusak-shigeru.txt) | [SS 1](ss/065-shigeru-09-rusak-shigeru.txt-p01.png) |
| ALL-066 | lilith | `066-lilith-09-rusak-lilith.txt` | 41 | [Teks](teks/066-lilith-09-rusak-lilith.txt) | [SS 1](ss/066-lilith-09-rusak-lilith.txt-p01.png) |
| ALL-067 | armisael | `067-armisael-09-gateway-tetap-hidup.txt` | 0 | [Teks](teks/067-armisael-09-gateway-tetap-hidup.txt) | [SS 1](ss/067-armisael-09-gateway-tetap-hidup.txt-p01.png) |
| ALL-068 | shigeru | `068-shigeru-09-pulih-shigeru.txt` | 0 | [Teks](teks/068-shigeru-09-pulih-shigeru.txt) | [SS 1](ss/068-shigeru-09-pulih-shigeru.txt-p01.png) |
| ALL-069 | lilith | `069-lilith-09-pulih-lilith.txt` | 0 | [Teks](teks/069-lilith-09-pulih-lilith.txt) | [SS 1](ss/069-lilith-09-pulih-lilith.txt-p01.png) |
| ALL-070 | armisael | `070-armisael-09-pulih-armisael.txt` | 0 | [Teks](teks/070-armisael-09-pulih-armisael.txt) | [SS 1](ss/070-armisael-09-pulih-armisael.txt-p01.png) |
| ALL-071 | unit-01 | `071-unit-01-10-sebelum-host.txt` | 0 | [Teks](teks/071-unit-01-10-sebelum-host.txt) | [SS 1](ss/071-unit-01-10-sebelum-host.txt-p01.png) |
| ALL-072 | spy | `072-spy-10-sebelum-host.txt` | 0 | [Teks](teks/072-spy-10-sebelum-host.txt) | [SS 1](ss/072-spy-10-sebelum-host.txt-p01.png) |
| ALL-073 | misato | `073-misato-10-sebelum-router.txt` | 0 | [Teks](teks/073-misato-10-sebelum-router.txt) | [SS 1](ss/073-misato-10-sebelum-router.txt-p01.png) |
| ALL-074 | gendo | `074-gendo-10-sebelum-router.txt` | 0 | [Teks](teks/074-gendo-10-sebelum-router.txt) | [SS 1](ss/074-gendo-10-sebelum-router.txt-p01.png) |
| ALL-075 | unit-01 | `075-unit-01-10-lilith-tetap-hidup.txt` | 0 | [Teks](teks/075-unit-01-10-lilith-tetap-hidup.txt) | [SS 1](ss/075-unit-01-10-lilith-tetap-hidup.txt-p01.png) |
| ALL-076 | unit-01 | `076-unit-01-10-rusak-pilot.txt` | 41 | [Teks](teks/076-unit-01-10-rusak-pilot.txt) | [SS 1](ss/076-unit-01-10-rusak-pilot.txt-p01.png) |
| ALL-077 | unit-02 | `077-unit-02-10-lilith-tetap-hidup.txt` | 0 | [Teks](teks/077-unit-02-10-lilith-tetap-hidup.txt) | [SS 1](ss/077-unit-02-10-lilith-tetap-hidup.txt-p01.png) |
| ALL-078 | unit-02 | `078-unit-02-10-rusak-pilot.txt` | 41 | [Teks](teks/078-unit-02-10-rusak-pilot.txt) | [SS 1](ss/078-unit-02-10-rusak-pilot.txt-p01.png) |
| ALL-079 | unit-00 | `079-unit-00-10-lilith-tetap-hidup.txt` | 0 | [Teks](teks/079-unit-00-10-lilith-tetap-hidup.txt) | [SS 1](ss/079-unit-00-10-lilith-tetap-hidup.txt-p01.png) |
| ALL-080 | unit-00 | `080-unit-00-10-rusak-pilot.txt` | 41 | [Teks](teks/080-unit-00-10-rusak-pilot.txt) | [SS 1](ss/080-unit-00-10-rusak-pilot.txt-p01.png) |
| ALL-081 | spy | `081-spy-10-spy-tetap-hidup.txt` | 0 | [Teks](teks/081-spy-10-spy-tetap-hidup.txt) | [SS 1](ss/081-spy-10-spy-tetap-hidup.txt-p01.png) |
| ALL-082 | misato | `082-misato-10-rusak-router.txt` | 0 | [Teks](teks/082-misato-10-rusak-router.txt) | [SS 1](ss/082-misato-10-rusak-router.txt-p01.png) |
| ALL-083 | gendo | `083-gendo-10-rusak-router.txt` | 0 | [Teks](teks/083-gendo-10-rusak-router.txt) | [SS 1](ss/083-gendo-10-rusak-router.txt-p01.png) |
| ALL-084 | unit-01 | `084-unit-01-10-setelah-misato.txt` | 41 | [Teks](teks/084-unit-01-10-setelah-misato.txt) | [SS 1](ss/084-unit-01-10-setelah-misato.txt-p01.png) |
| ALL-085 | misato | `085-misato-10-setelah-misato-router.txt` | 0 | [Teks](teks/085-misato-10-setelah-misato-router.txt) | [SS 1](ss/085-misato-10-setelah-misato-router.txt-p01.png) |
| ALL-086 | gendo | `086-gendo-10-setelah-misato-router.txt` | 0 | [Teks](teks/086-gendo-10-setelah-misato-router.txt) | [SS 1](ss/086-gendo-10-setelah-misato-router.txt-p01.png) |
| ALL-087 | misato | `087-misato-10-pulih-router.txt` | 0 | [Teks](teks/087-misato-10-pulih-router.txt) | [SS 1](ss/087-misato-10-pulih-router.txt-p01.png) |
| ALL-088 | gendo | `088-gendo-10-pulih-router.txt` | 0 | [Teks](teks/088-gendo-10-pulih-router.txt) | [SS 1](ss/088-gendo-10-pulih-router.txt-p01.png) |
| ALL-089 | unit-01 | `089-unit-01-10-pulih-host.txt` | 0 | [Teks](teks/089-unit-01-10-pulih-host.txt) | [SS 1](ss/089-unit-01-10-pulih-host.txt-p01.png) |
| ALL-090 | unit-02 | `090-unit-02-10-pulih-host.txt` | 0 | [Teks](teks/090-unit-02-10-pulih-host.txt) | [SS 1](ss/090-unit-02-10-pulih-host.txt-p01.png) |
| ALL-091 | unit-00 | `091-unit-00-10-pulih-host.txt` | 0 | [Teks](teks/091-unit-00-10-pulih-host.txt) | [SS 1](ss/091-unit-00-10-pulih-host.txt-p01.png) |
| ALL-092 | spy | `092-spy-10-pulih-host.txt` | 0 | [Teks](teks/092-spy-10-pulih-host.txt) | [SS 1](ss/092-spy-10-pulih-host.txt-p01.png) |
| ALL-093 | unit-01 | `093-unit-01-10-pulih-unit01-terakhir.txt` | 0 | [Teks](teks/093-unit-01-10-pulih-unit01-terakhir.txt) | [SS 1](ss/093-unit-01-10-pulih-unit01-terakhir.txt-p01.png) |
| ALL-094 | gendo | `094-gendo-10-bukti-translasi.txt` | 0 | [Teks](teks/094-gendo-10-bukti-translasi.txt) | [SS 1](ss/094-gendo-10-bukti-translasi.txt-p01.png) |
