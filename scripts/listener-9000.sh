#!/bin/sh
# Listener TCP 9000 untuk uji soal 17 & 19 (Armisael, Zeruel, Lilith, Pen-Pen)
# Setiap pesan yang masuk dicatat ke /root/l9000.log
if command -v nc.traditional >/dev/null 2>&1; then
  ( while true; do nc.traditional -l -p 9000; echo "--"; done ) >> /root/l9000.log 2>&1 &
else
  ( while true; do nc -l -p 9000 2>/dev/null || nc -l 9000; echo "--"; done ) >> /root/l9000.log 2>&1 &
fi
