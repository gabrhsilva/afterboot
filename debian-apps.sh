#!/usr/bin/env bash
set -euo pipefail

APT_PKGS=(
    # adicione pacotes aqui
)

install_apt() {
    sudo apt-get update -qq
    sudo apt-get install -y "${APT_PKGS[@]}"
}

[ ${#APT_PKGS[@]} -gt 0 ] && install_apt
