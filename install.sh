#!/usr/bin/env bash
set -euo pipefail

if [[ "$EUID" -eq 0 ]]; then
  echo "No ejecutes este instalador con sudo; se solicitará cuando haga falta." >&2
  exit 1
fi

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PACKAGES_DIR="$SCRIPT_DIR/packages"

# base instala git y base-devel, necesarios para compilar yay en aur.sh.
INSTALL_SCRIPTS=(
  base.sh
  desktop.sh
  aur.sh
)

for script in "${INSTALL_SCRIPTS[@]}"; do
  if [[ ! -f "$PACKAGES_DIR/$script" ]]; then
    echo "No se encontró el script de instalación: $PACKAGES_DIR/$script" >&2
    exit 1
  fi
done

for script in "${INSTALL_SCRIPTS[@]}"; do
  echo
  echo "==> Ejecutando $script"
  bash "$PACKAGES_DIR/$script"
done

echo
echo "==> Copiando configuración a $HOME/.config"
mkdir -p "$HOME/.config"
cp -a "$SCRIPT_DIR/.config/." "$HOME/.config/"

echo
echo "==> Copiando wallpapers a $HOME/Pictures/wallpapers"
mkdir -p "$HOME/Pictures/wallpapers"
cp -a "$SCRIPT_DIR/wallpapers/." "$HOME/Pictures/wallpapers/"

echo
echo "Instalación completa."
