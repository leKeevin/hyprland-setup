#!/usr/bin/env bash
set -euo pipefail

log() {
    echo "[HYPRLAND] $1"
}

install_pacman() {
    sudo pacman -S --needed --noconfirm "$@"
}

install_aur() {
    yay -S --needed --noconfirm "$@"
}

log "Instalando paquetes base de Hyprland..."

install_pacman \
    hyprland \
    waybar \
    kitty \
    wofi \
    dunst \
    grim \
    slurp \
    wl-clipboard \
    xdg-user-dirs \
    polkit-gnome \
    hyprpaper

log "Instalando componentes AUR..."

install_aur \
    xdg-desktop-portal-hyprland

log "Inicializando directorios XDG..."
xdg-user-dirs-update

log "Ecosistema Hyprland instalado correctamente"