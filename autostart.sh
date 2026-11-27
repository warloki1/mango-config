# Portal
systemctl --user restart xdg-desktop-portal &
/usr/lib/xdg-desktop-portal-wlr >/dev/null 2>&1 &
# Notificações
mako >/dev/null 2>&1 &
# Papel de parede
swaybg -i ~/.config/mango/wallpaper/godz1.jpg >/dev/null 2>&1 &
# Clipboard text & image
wl-clip-persist --clipboard regular >/dev/null 2>&1 &
wl-paste --type text --watch cliphist store >/dev/null 2>&1 &
wl-paste --type image --watch cliphist store &
# Rede
nm-applet >/dev/null 2>&1 &
# Autenticação gráfica
/usr/lib/xfce-polkit/xfce-polkit >/dev/null 2>&1 &
# outros
swayosd-server >/dev/null 2>&1 &
