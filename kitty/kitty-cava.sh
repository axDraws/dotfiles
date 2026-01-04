#!/bin/bash

# Cierra sesiones previas de tmux
tmux kill-session -t visual 2>/dev/null

# Crea una nueva sesión con Neovim
tmux new-session -d -s visual 'nvim'

# Panel derecho: cava (con verificación de errores)
tmux split-window -h -p 20 '
    if ! command -v cava &>/dev/null; then
        echo "✗ Error: Instala cava con: paru -S cava";
        sleep 5;
    else
        cava || echo "✗ Asegúrate de que hay audio activo";
        exec bash;  # Mantiene el panel abierto
    fi
'

# Enfoca Neovim y ajusta el layout
tmux select-pane -L
tmux select-layout tiled

# Conecta a la sesión
tmux attach-session -t visual
