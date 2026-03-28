#!/usr/bin/env bash
set -e

echo "[CONFIGS] Copiando configuraciones..."

CONFIG_SOURCE="$(pwd)/configs"
CONFIG_TARGET="$HOME/.config"
BACKUP_DIR="$HOME/.config-backup"

mkdir -p "$CONFIG_TARGET"
mkdir -p "$BACKUP_DIR"

# incluir archivos ocultos
shopt -s dotglob

for item in "$CONFIG_SOURCE"/*; do
    name=$(basename "$item")
    target="$CONFIG_TARGET/$name"

    if [ -e "$target" ]; then
        echo "Respaldando $name..."
        rm -rf "$BACKUP_DIR/$name"
        cp -r "$target" "$BACKUP_DIR/"
    fi

    echo "Copiando $name..."
    rm -rf "$target"
    cp -r "$item" "$target"
done

echo "[CONFIGS] Configs aplicadas correctamente ✅"