#!/bin/bash

options="Apagar\nReiniciar\nSuspender\nCerrar sesión"

selected=$(echo -e "$options" | wofi --dmenu --prompt "Menú de energía")

case $selected in
    "Apagar") systemctl poweroff ;;
    "Reiniciar") systemctl reboot ;;
    "Suspender") systemctl suspend ;;
    "Cerrar sesión") swaymsg exit ;;  # Para Sway (i3: i3-msg exit)
esac
