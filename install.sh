#!/bin/bash

echo "🚀 Instalando dotfiles..."

CONFIG="$HOME/.config"

mkdir -p "$CONFIG"

ln -sf "$PWD/hypr"     "$CONFIG/hypr"
ln -sf "$PWD/kitty"    "$CONFIG/kitty"
ln -sf "$PWD/nvim"     "$CONFIG/nvim"
ln -sf "$PWD/waybar"   "$CONFIG/waybar"

echo "✅ Dotfiles instalados"
echo "⚠️ Reinicia sesión antes de usar Hyprland"

