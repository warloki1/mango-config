#!/bin/bash

opcoes="1. Performance\n2. Schedutil\n3. PowerSave"

escolha=$(echo -e "$opcoes" | fuzzel --dmenu -l 3 --prompt "Perfil CPU: ")

case "$escolha" in
*"Performance"*)
  sudo cpupower frequency-set --governor performance
  notify-send cpupower "Performance"
  ;;
*"Schedutil"*)
  sudo cpupower frequency-set --governor schedutil
  notify-send cpupower "Schedutil"
  ;;
*"PowerSave"*)
  sudo cpupower frequency-set --governor conservative
  notify-send cpupower "power-save"
  ;;
*) exit 0 ;;
esac
