set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
AUR_LIST="$SCRIPT_DIR/aur.txt"

if ! command -v yay >/dev/null 2>&1; then
    echo "Instalando yay-bin..."

    BUILD_DIR="$(mktemp -d)"
    trap 'rm -rf "$BUILD_DIR"' EXIT

    git clone https://aur.archlinux.org/yay-bin.git \
        "$BUILD_DIR/yay-bin"

    cd "$BUILD_DIR/yay-bin"
    makepkg -si
fi

echo "yay está instalado."

# Instalar los paquetes declarados en aur.txt.
if [[ -f "$AUR_LIST" ]]; then
    while IFS= read -r package || [[ -n "$package" ]]; do
        [[ -z "$package" || "$package" == \#* ]] && continue

        echo "Instalando paquete AUR: $package"
        yay -S --needed "$package"
    done < "$AUR_LIST"
else
    echo "No existe aur.txt; no hay paquetes AUR adicionales."
fi

echo "Instalación de paquetes AUR finalizada."
