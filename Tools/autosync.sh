#!/usr/bin/env bash
# Sincroniza tu configuración viva de KDE/Konveyor/kitty/fastfetch con este repo
# y hace commit + push solo si hay cambios reales.
#
# Uso manual:
#   Tools/autosync.sh            # sincroniza y publica si hace falta
#   Tools/autosync.sh --dry-run  # enseña qué cambiaría, sin tocar git
#
# Pensado para ejecutarse con un timer de systemd (ver systemd/README.md).

set -euo pipefail

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
dry_run=false
[[ "${1:-}" == "--dry-run" ]] && dry_run=true

log_dir="${XDG_STATE_HOME:-$HOME/.local/state}/plasma-dotfiles"
mkdir -p "$log_dir"
log_file="$log_dir/sync.log"

log() { printf '[%s] %s\n' "$(date '+%F %T')" "$*" >>"$log_file"; }

copy_if_exists() {
  local src=$1 dst=$2
  [[ -f "$src" ]] || return 0
  mkdir -p "$(dirname "$dst")"
  cp -p "$src" "$dst"
}

sync_kde() {
  local name
  for name in kwinrc kwinrulesrc kdeglobals plasmarc plasmashellrc \
              plasma-org.kde.plasma.desktop-appletsrc kglobalshortcutsrc \
              kscreenlockerrc ksplashrc; do
    copy_if_exists "$HOME/.config/$name" "$repo/kde/$name"
  done
}

sync_konveyor() {
  local name
  for name in config.kdl taskbarrc; do
    copy_if_exists "$HOME/.config/konveyor/$name" "$repo/konveyor/$name"
  done
}

sync_kitty() {
  copy_if_exists "$HOME/.local/share/color-schemes/KittyBlack.colors" \
                 "$repo/kitty/KittyBlack.colors"
  copy_if_exists "$HOME/.config/kitty/kitty.conf" "$repo/kitty/kitty.conf"
}

sync_fastfetch() {
  copy_if_exists "$HOME/.config/fastfetch/config.jsonc" "$repo/fastfetch/config.jsonc"
  copy_if_exists "$HOME/.config/fastfetch/ascii/logo.txt" "$repo/fastfetch/ascii/logo.txt"
}

sync_kde
sync_konveyor
sync_kitty
sync_fastfetch

if $dry_run; then
  git -C "$repo" status --short
  exit 0
fi

git -C "$repo" add -A kde konveyor kitty fastfetch

if git -C "$repo" diff --cached --quiet; then
  log "sin cambios"
  exit 0
fi

changed=$(git -C "$repo" diff --cached --name-only | tr '\n' ' ')
git -C "$repo" commit -q -m "sync: configuración de $(date '+%Y-%m-%d')" \
  -m "Archivos: $changed"

for intento in 1 2 3; do
  if git -C "$repo" push -q 2>>"$log_file"; then
    log "commit publicado: $changed"
    exit 0
  fi
  log "push falló (intento $intento), reintentando con rebase"
  git -C "$repo" pull -q --rebase --autostash >>"$log_file" 2>&1 || true
  sleep 5
done

log "ERROR: no se pudo publicar el commit"
exit 1
