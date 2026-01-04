#!/bin/bash

WALL_DIR="/home/axelih/Imágenes/wallpapers"
INTERVAL=60 # tiempo entre cambios en segundos (600 = 10 minutos)

# espera a que swww-daemon esté corriendo
while ! pgrep -x "swww-daemon" > /dev/null; do
    sleep 1
done

# bucle infinito de cambio de fondos
while true; do
    IMG=$(find "$WALL_DIR" -type f | shuf -n 1)
    swww img "$IMG" --transition-type grow --transition-duration 2 --transition-fps 60
    sleep $INTERVAL
done

