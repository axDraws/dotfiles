#!/bin/bash
export LANG=C.UTF-8
export LC_ALL=C.UTF-8

# Ejecuta Cava en raw mode con tu config
cava -p ~/.config/cava/config | while IFS= read -r line; do
    bars=""

    # Extraer solo números (0-9)
    numbers=$(echo "$line" | grep -o '[0-9]\+')

    # Si no hay números, rellenar con 1
    [[ -z "$numbers" ]] && numbers="1 1 1 1 1 1 1 1"

    for value in $numbers; do
        # mínimo 1 bloque, máximo 9
        ((value < 1)) && value=1
        ((value > 9)) && value=9

        # Genera bloques Unicode
        bars+=$(printf "%${value}s" "" | tr " " "█")
        bars+=" "
    done

    # Limpiar espacio final y ancho máximo
    bars=${bars% }
    bars=${bars:0:20}

    # Imprime JSON seguro para Waybar
    jq -n --arg text "$bars" '{text: $text, class: "cava"}'
done

