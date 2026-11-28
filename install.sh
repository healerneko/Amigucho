#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PARENT_DIR="$(dirname -- "$SCRIPT_DIR")"

if [[ -f "$PARENT_DIR/GTA5.exe" ]]; then
    GAME_DIR="$PARENT_DIR"
elif [[ -f "$PARENT_DIR/gta_data/GTA5.exe" ]]; then
    GAME_DIR="$PARENT_DIR/gta_data"
else
    printf 'Erro: não encontrei GTA5.exe.\n' >&2
    printf 'Coloque a pasta Amigucho dentro da pasta do GTA V (ou ao lado de gta_data/).\n' >&2
    exit 1
fi

ICON_SOURCE="$SCRIPT_DIR/assets/icon.png"
if [[ ! -f "$ICON_SOURCE" ]]; then
    printf 'Erro: ícone não encontrado em: %s\n' "$ICON_SOURCE" >&2
    exit 1
fi

LAUNCHER_SOURCE="$SCRIPT_DIR/GTA V.sh"
if [[ ! -f "$LAUNCHER_SOURCE" ]]; then
    printf 'Erro: script de inicialização não encontrado: %s\n' "$LAUNCHER_SOURCE" >&2
    exit 1
fi

APPLICATIONS_DIR="$HOME/.local/share/applications"
ICONS_DIR="$HOME/.local/share/icons"
DESKTOP_FILE="$APPLICATIONS_DIR/GTA V.desktop"
ICON_FILE="$ICONS_DIR/GTA V.png"

mkdir -p -- "$APPLICATIONS_DIR" "$ICONS_DIR"
install -m 755 "$LAUNCHER_SOURCE" "$SCRIPT_DIR/GTA V.sh"
install -m 644 "$ICON_SOURCE" "$ICON_FILE"

cat > "$DESKTOP_FILE" <<EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=Grand Theft Auto V
Comment=Iniciar Grand Theft Auto V
Exec=/usr/bin/env bash "$SCRIPT_DIR/GTA V.sh"
Path=$GAME_DIR
Icon=$ICON_FILE
Terminal=false
Categories=Game;
StartupNotify=true
EOF

chmod 644 "$DESKTOP_FILE"

printf 'Atalho instalado com sucesso!\n'
printf 'Jogo: %s\n' "$GAME_DIR"
printf 'Atalho: %s\n' "$DESKTOP_FILE"
printf 'Procure por “Grand Theft Auto V” no menu de aplicativos.\n'
