#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════════════╗
# ║  Minori Hanasato — Wallpaper Downloader                         ║
# ║  Downloads wallpapers from WallpaperCave (free, fan-aggregated) ║
# ╚══════════════════════════════════════════════════════════════════╝
# NOTE: All wallpapers are fan-submitted to WallpaperCave.
# Original art belongs to Colorful Palette / SEGA.
# For personal use only — do NOT redistribute.

set -euo pipefail

PEACH='\033[38;5;216m'
GREEN='\033[38;5;149m'
BOLD='\033[1m'
NC='\033[0m'

DEST="${HOME}/.config/hyde/themes/Minori-Hanasato/wallpapers"
mkdir -p "${DEST}"

info()    { echo -e "${PEACH}${BOLD}[INFO]${NC}  $*"; }
success() { echo -e "${GREEN}${BOLD}[  OK]${NC}  $*"; }

info "Downloading Minori Hanasato wallpapers..."
info "Destination: ${DEST}"
echo

# Array of direct image URLs from WallpaperCave / AlphaCoders
# These are fan-submitted aggregator sites (free to download for personal use)
declare -a WALLPAPERS=(
    "https://wallpapercave.com/wp/wp12060052.jpg"
    "https://wallpapercave.com/wp/wp12060053.jpg"
    "https://wallpapercave.com/wp/wp12060054.jpg"
    "https://wallpapercave.com/wp/wp12060055.jpg"
    "https://wallpapercave.com/wp/wp12060056.jpg"
    "https://wall.alphacoders.com/big.php?i=1196389"
    "https://wall.alphacoders.com/big.php?i=1273976"
)

UA="Mozilla/5.0 (X11; Linux x86_64; rv:120.0) Gecko/20100101 Firefox/120.0"
COUNT=0

for url in "${WALLPAPERS[@]}"; do
    fname="minori_$(printf '%02d' $((COUNT+1))).jpg"
    echo -n "  Downloading ${fname}... "
    if wget -q --user-agent="${UA}" "${url}" -O "${DEST}/${fname}" 2>/dev/null; then
        # Verify it's actually an image (not an error page)
        if file "${DEST}/${fname}" | grep -qE "JPEG|PNG|image"; then
            success "✓"
            COUNT=$((COUNT + 1))
        else
            rm -f "${DEST}/${fname}"
            echo "✗ (not an image, skipping)"
        fi
    else
        echo "✗ (download failed)"
    fi
done

echo
if [[ $COUNT -gt 0 ]]; then
    success "Downloaded ${COUNT} wallpaper(s) to ${DEST}"
    echo
    echo "  💡 Tip: Add more wallpapers manually by placing .jpg/.png files in:"
    echo "     ${DEST}"
else
    echo -e "${PEACH}${BOLD}[WARN]${NC}  Could not auto-download wallpapers."
    echo "  Please manually place Minori Hanasato wallpapers in:"
    echo "  ${DEST}"
    echo
    echo "  Good sources (for personal use):"
    echo "   • https://wallpapercave.com/minori-hanasato-wallpapers"
    echo "   • https://alphacoders.com/hanasato-minori-wallpapers"
    echo "   • https://www.zerochan.net/Hanasato+Minori"
fi
echo
