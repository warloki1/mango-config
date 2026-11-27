#!/bin/bash

pkill -x wlsunset

opcoes="1. Desativado (6500K)\n2. Suave (5000K)\n3. Noturno (4000K)\n4. Leitura (3000K)"

escolha=$(echo -e "$opcoes" | fuzzel --dmenu -l 4 --prompt "Filtro de Luz: ")

case "$escolha" in
*"Desativado"*) exit 0 ;;
*"Suave"*) wlsunset -t 5000 -T 6500 & ;;
*"Noturno"*) wlsunset -t 4000 -T 6500 & ;;
*"Extrema"*) wlsunset -t 3000 -T 6500 & ;;
*) exit 0 ;;
esac
