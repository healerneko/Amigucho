#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PARENT_DIR="$(dirname -- "$SCRIPT_DIR")"

if [[ -f "$PARENT_DIR/GTA5.exe" ]]; then
    GAME_DIR="$PARENT_DIR"
elif [[ -f "$PARENT_DIR/gta_data/GTA5.exe" ]]; then
    GAME_DIR="$PARENT_DIR/gta_data"
else
    printf 'Não encontrei GTA5.exe ao lado da pasta Amigucho nem em gta_data/.\n' >&2
    exit 1
fi

cd -- "$GAME_DIR"
exec wine GTA5.exe
