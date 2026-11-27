#!/bin/bash

opcoes="1.   Filtro de Luz\n2.   Perfil da CPU\n3. ⏻  Opções de Energia"

escolha=$(echo -e "$opcoes" | fuzzel --dmenu -l 3 --prompt "Sistema: ")

case "$escolha" in
*"Luz"*) ~/.config/mango/scripts/menu-wlsunset.sh ;;
*"CPU"*) ~/.config/mango/scripts/menu-power.sh ;;
*"Energia"*) ~/.config/mango/scripts/power-menu.sh ;;
*) exit 0 ;;
esac
