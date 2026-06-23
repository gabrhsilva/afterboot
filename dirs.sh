#!/usr/bin/env bash
set -euo pipefail

dirs=(
    ~/note

    ~/src/me/code
    ~/src/me/music
    ~/src/work/mify

    ~/.assets/wallpapers
    ~/.assets/fonts
    ~/.assets/icons
    ~/.assets/themes

    # mount points — não populados, montados pelo servidor
    ~/trashbin/dump
    ~/trashbin/library
    ~/trashbin/archive
)

for dir in "${dirs[@]}"; do
    mkdir -p "$dir"
done
