# Rute statis dari engine sesi aktual

Gendo juga mempertahankan default route hasil DHCP; connected routes dibuat kernel.

### yui

```sh
ip route replace default via 192.217.4.109 dev eth0
ip route replace 192.217.0.0/23 via 192.217.4.138 dev eth3
ip route replace 192.217.4.32/28 via 192.217.4.142 dev eth2
ip route replace 192.217.4.0/27 via 192.217.4.146 dev eth4
```

### hikari

```sh
ip route replace default via 192.217.4.113 dev eth0
ip route replace 192.217.3.224/27 via 192.217.4.150 dev eth1
```

### gendo

```sh
ip route replace 192.217.0.0/23 via 192.217.4.110 dev eth0
ip route replace 192.217.3.0/25 via 192.217.4.110 dev eth0
ip route replace 192.217.4.0/27 via 192.217.4.110 dev eth0
ip route replace 192.217.4.32/28 via 192.217.4.110 dev eth0
ip route replace 192.217.4.136/29 via 192.217.4.110 dev eth0
ip route replace 192.217.4.144/30 via 192.217.4.110 dev eth0
ip route replace 192.217.2.0/24 via 192.217.4.114 dev eth1
ip route replace 192.217.3.224/27 via 192.217.4.114 dev eth1
ip route replace 192.217.4.148/30 via 192.217.4.114 dev eth1
ip route replace 192.217.3.128/26 via 192.217.4.118 dev eth2
ip route replace 192.217.4.48/29 via 192.217.4.118 dev eth2
ip route replace 192.217.4.96/30 via 192.217.4.118 dev eth2
ip route replace 192.217.4.152/29 via 192.217.4.118 dev eth2
ip route replace 192.217.4.100/30 via 192.217.4.122 dev eth3
ip route replace 192.217.4.64/29 via 192.217.4.126 dev eth4
ip route replace 192.217.4.80/28 via 192.217.4.130 dev eth5
ip route replace 192.217.4.160/30 via 192.217.4.130 dev eth5
ip route replace 192.217.3.192/27 via 192.217.4.134 dev eth6
ip route replace 192.217.4.56/29 via 192.217.4.134 dev eth6
ip route replace 192.217.4.72/29 via 192.217.4.134 dev eth6
ip route replace 192.217.4.164/30 via 192.217.4.134 dev eth6
ip route replace 192.217.4.168/30 via 192.217.4.134 dev eth6
```

### kaji

```sh
ip route replace default via 192.217.4.121 dev eth0
```

### asuka

```sh
ip route replace default via 192.217.4.117 dev eth0
ip route replace 192.217.3.128/26 via 192.217.4.154 dev eth1
ip route replace 192.217.4.48/29 via 192.217.4.158 dev eth2
```

### shigeru

```sh
ip route replace default via 192.217.4.129 dev eth0
ip route replace 192.217.4.88/29 via 192.217.4.162 dev eth2
```

### maya

```sh
ip route replace default via 192.217.4.165 dev eth0
```

### mari

```sh
ip route replace default via 192.217.4.141 dev eth0
```

### shinji

```sh
ip route replace default via 192.217.4.145 dev eth0
```

### rei

```sh
ip route replace default via 192.217.4.137 dev eth0
```

### kensuke

```sh
ip route replace default via 192.217.4.153 dev eth0
```

### kaworu

```sh
ip route replace default via 192.217.4.149 dev eth0
```

### ritsuko

```sh
ip route replace default via 192.217.4.157 dev eth0
```

### misato

```sh
ip route replace default via 192.217.4.125 dev eth0
```

### makoto

```sh
ip route replace default via 192.217.4.161 dev eth0
```

### fuyutsuki

```sh
ip route replace default via 192.217.4.133 dev eth0
ip route replace 192.217.3.192/27 via 192.217.4.166 dev eth2
ip route replace 192.217.4.72/29 via 192.217.4.170 dev eth1
```

### toji

```sh
ip route replace default via 192.217.4.169 dev eth0
```
