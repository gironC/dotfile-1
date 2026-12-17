
set -euo pipefail

PACKAGES=(
  hyprlock
  hypridle
  swaybg

  mako

  grim
  slurp

  wl-clipboard
  cliphist

  matugen
  quickshell
  rclone
  fuse3
)

sudo pacman -S --needed "${PACKAGES[@]}"

echo "Herramientas de escritorio instaladas."