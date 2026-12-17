
set -euo pipefail

PACKAGES=(
  hyprland
  kitty
  sddm
  base-devel
  git

  networkmanager
  bluez
  bluez-utils
  blueman

  polkit
  hyprpolkitagent

  pipewire
  pipewire-pulse
  xdg-desktop-portal-hyprland
  xdg-desktop-portal-gtk
  qt5-wayland
  qt6-wayland
  xorg-xwayland

  brightnessctl
  playerctl
  udisks2
  gvfs
  noto-fonts
  ttf-jetbrains-mono-nerd
  fcitx5-im fcitx5-mozc

  thunar
  tumbler
  ffmpegthumbnailer
  thunar-archive-plugin
  thunar-volman

)
sudo pacman -S --needed "${PACKAGES[@]}"

sudo systemctl enable --now NetworkManager
sudo systemctl enable --now bluetooth
sudo systemctl enable sddm

echo "Dependencias base instaladas."
