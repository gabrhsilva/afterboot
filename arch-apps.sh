#!/usr/bin/env bash
set -euo pipefail

PACMAN_PKGS=(
    # adicione pacotes aqui
)

AUR_PKGS=(
    # adicione pacotes AUR aqui
)

install_pacman() {
    sudo pacman -S --needed --noconfirm "${PACMAN_PKGS[@]}"
}

install_aur() {
    if ! command -v yay &>/dev/null; then
        echo "yay não encontrado, instalando..."
        sudo pacman -S --needed --noconfirm git base-devel
        git clone https://aur.archlinux.org/yay.git /tmp/yay
        (cd /tmp/yay && makepkg -si --noconfirm)
    fi
    yay -S --needed --noconfirm "${AUR_PKGS[@]}"
}

[ ${#PACMAN_PKGS[@]} -gt 0 ] && install_pacman
[ ${#AUR_PKGS[@]} -gt 0 ] && install_aur
