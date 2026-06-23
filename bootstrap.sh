#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

detect_distro() {
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        echo "$ID"
    else
        echo "unknown"
    fi
}

DISTRO=$(detect_distro)

bash "$SCRIPT_DIR/dirs.sh"

case "$DISTRO" in
    arch | manjaro | endeavouros)
        bash "$SCRIPT_DIR/arch-apps.sh"
        ;;
    debian | ubuntu | pop | linuxmint)
        bash "$SCRIPT_DIR/debian-apps.sh"
        ;;
    *)
        echo "Distro '$DISTRO' não suportada." >&2
        exit 1
        ;;
esac

# Bootstrap.sh roda bash <(curl -fsSL https://raw.githubusercontent.com/gabrhsilva/dotfiles/main/bootstrap.sh) para configurar o dotfiles com a permissão do user