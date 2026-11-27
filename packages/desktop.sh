
set -euo pipefail

PACKAGES=(
  hyprlock
  hypridle
  hyprpaper
  swaybg

  mako

  grim
  slurp

  wl-clipboard
  cliphist

  matugen
  quickshell
)

sudo pacman -S --needed "${PACKAGES[@]}"

echo "Herramientas de escritorio instaladas."