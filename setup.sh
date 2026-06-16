#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════════════╗
# ║  Minori Hanasato Theme — Setup Script v2.0                      ║
# ║  Project SEKAI · MORE MORE JUMP! · Peach Idol Edition           ║
# ╚══════════════════════════════════════════════════════════════════╝
set -euo pipefail

# ── Colours ───────────────────────────────────────────────────────
PEACH='\033[38;5;216m'
PINK='\033[38;5;217m'
CREAM='\033[38;5;230m'
BROWN='\033[38;5;137m'
GREEN='\033[38;5;149m'
RED='\033[38;5;203m'
BOLD='\033[1m'
NC='\033[0m'

info()    { echo -e "${PEACH}${BOLD}[INFO]${NC}  $*"; }
success() { echo -e "${GREEN}${BOLD}[  OK]${NC}  $*"; }
warn()    { echo -e "${PINK}${BOLD}[WARN]${NC}  $*"; }
error()   { echo -e "${RED}${BOLD}[FAIL]${NC}  $*" >&2; }

THEME_NAME="Minori-Hanasato"
HYDE_THEME_DIR="${HOME}/.config/hyde/themes/${THEME_NAME}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="${SCRIPT_DIR}/Configs/.config/hyde/themes/${THEME_NAME}"

echo -e "${PEACH}${BOLD}"
cat << 'EOF'
  ╔══════════════════════════════════════════╗
  ║     Minori Hanasato Theme Installer     ║
  ║     🌸 Let's do our best, Producer! 🌸  ║
  ╚══════════════════════════════════════════╝
EOF
echo -e "${NC}"

# ── Prerequisites ─────────────────────────────────────────────────
info "Checking for HyDE installation..."
if [[ -d "${HOME}/.config/hyde" ]]; then
    success "HyDE found at ~/.config/hyde"
elif [[ -d "${HOME}/HyDE" ]]; then
    success "HyDE found at ~/HyDE"
else
    warn "HyDE not detected. Install HyDE first: https://github.com/Hyde-project/hyde"
    warn "Continuing anyway — files will be placed in the expected location."
fi

# ── Create directories ─────────────────────────────────────────────
info "Creating theme directories..."
mkdir -p "${HYDE_THEME_DIR}"/{wallbash,hypr,waybar,rofi,hyprlock}
mkdir -p "${HYDE_THEME_DIR}/wallpapers"
mkdir -p "${SCRIPT_DIR}/Source/arcs"
success "Directories ready."

# ── Copy config files ──────────────────────────────────────────────
info "Installing theme configuration files..."

copy_if_exists() {
    local src="$1" dst="$2"
    if [[ -f "${src}" ]]; then
        cp -v "${src}" "${dst}"
    else
        warn "Source not found, skipping: ${src}"
    fi
}

copy_if_exists "${CONFIG_SRC}/theme.conf"                  "${HYDE_THEME_DIR}/theme.conf"
copy_if_exists "${CONFIG_SRC}/wallbash/Wall-Ways.dcol"     "${HYDE_THEME_DIR}/wallbash/Wall-Ways.dcol"
copy_if_exists "${CONFIG_SRC}/hypr/colors.conf"            "${HYDE_THEME_DIR}/hypr/colors.conf"
copy_if_exists "${CONFIG_SRC}/waybar/style.css"            "${HYDE_THEME_DIR}/waybar/style.css"
copy_if_exists "${CONFIG_SRC}/rofi/minori.rasi"            "${HYDE_THEME_DIR}/rofi/minori.rasi"
copy_if_exists "${CONFIG_SRC}/hyprlock/minori.conf"        "${HYDE_THEME_DIR}/hyprlock/minori.conf"

success "Config files installed."

# ── Download assets ────────────────────────────────────────────────
echo
echo -e "${CREAM}${BOLD}Optional: Download theme assets?${NC}"
read -rp "  [y/N] " REPLY
echo

if [[ "${REPLY}" =~ ^[Yy]$ ]]; then
    ARC_DIR="${SCRIPT_DIR}/Source/arcs"
    info "Downloading GTK theme (Orchis-Peach)..."
    wget -q --show-progress \
        "https://github.com/vinceliuice/Orchis-theme/archive/refs/tags/2024-11-03.tar.gz" \
        -O "${ARC_DIR}/Gtk_Orchis-Peach.tar.gz" && success "GTK theme downloaded." || warn "GTK download failed."

    info "Downloading icon theme (Tela-circle-peach)..."
    wget -q --show-progress \
        "https://github.com/vinceliuice/Tela-icon-theme/archive/refs/tags/2024-04-19.tar.gz" \
        -O "${ARC_DIR}/Icon_Tela-circle-peach.tar.gz" && success "Icons downloaded." || warn "Icon download failed."

    info "Downloading cursor theme (Bibata-Modern-Classic)..."
    wget -q --show-progress \
        "https://github.com/ful1e5/Bibata_Cursor/releases/download/v2.0.0/Bibata-Modern-Classic.tar.gz" \
        -O "${ARC_DIR}/Cursor_Bibata-Modern-Classic.tar.gz" && success "Cursors downloaded." || warn "Cursor download failed."

    info "Downloading Poppins font..."
    wget -q --show-progress \
        "https://github.com/google/fonts/raw/main/ofl/poppins/Poppins.zip" \
        -O "${ARC_DIR}/Font_Poppins.zip" && success "Font downloaded." || warn "Font download failed."
else
    info "Skipping asset downloads."
fi

# ── Wallpapers ─────────────────────────────────────────────────────
echo
echo -e "${PINK}${BOLD}Wallpaper setup:${NC}"
echo -e "  Place 8–10 Minori Hanasato wallpapers in:"
echo -e "  ${BROWN}${HYDE_THEME_DIR}/wallpapers/${NC}"
echo

# ── Apply theme ────────────────────────────────────────────────────
echo -e "${CREAM}${BOLD}Apply theme now?${NC}"
read -rp "  [y/N] " APPLY
echo

if [[ "${APPLY}" =~ ^[Yy]$ ]]; then
    if command -v hydectl &>/dev/null; then
        info "Applying theme with hydectl..."
        hydectl theme set "${THEME_NAME}" && success "Theme applied via hydectl!"
    elif command -v Hyde &>/dev/null; then
        info "Applying theme with Hyde..."
        Hyde theme set "${THEME_NAME}" && success "Theme applied via Hyde!"
    elif [[ -f "${HOME}/HyDE/Scripts/themepatcher.sh" ]]; then
        info "Applying theme with themepatcher..."
        bash "${HOME}/HyDE/Scripts/themepatcher.sh" "${THEME_NAME}" && success "Theme applied!"
    else
        warn "Could not detect HyDE CLI. Apply manually:"
        echo "  hydectl theme set ${THEME_NAME}"
    fi
fi

echo
echo -e "${PEACH}${BOLD}══════════════════════════════════════════${NC}"
echo -e "${PINK}${BOLD}  🌟 Installation complete!                ${NC}"
echo -e "${CREAM}     Let's shine together, Producer!       ${NC}"
echo -e "${PEACH}${BOLD}══════════════════════════════════════════${NC}"
echo

# ── Fastfetch ──────────────────────────────────────────────────────
echo
echo -e "${CREAM}${BOLD}Install Minori fastfetch config?${NC}"
read -rp "  [y/N] " FF_REPLY
echo

if [[ "${FF_REPLY}" =~ ^[Yy]$ ]]; then
    FF_DIR="${HOME}/.config/fastfetch"
    mkdir -p "${FF_DIR}"
    info "Installing fastfetch config..."
    copy_if_exists "${SCRIPT_DIR}/Configs/.config/fastfetch/config.jsonc" "${FF_DIR}/config.jsonc"
    copy_if_exists "${SCRIPT_DIR}/Configs/.config/fastfetch/minori.txt"   "${FF_DIR}/minori.txt"
    success "Fastfetch config installed! Run 'fastfetch' to see Minori. ✨"
fi

# ── Wallpapers ─────────────────────────────────────────────────────
echo
echo -e "${CREAM}${BOLD}Try to auto-download Minori wallpapers?${NC}"
echo -e "  ${BROWN}(for personal use only — art belongs to Colorful Palette/SEGA)${NC}"
read -rp "  [y/N] " WP_REPLY
echo

if [[ "${WP_REPLY}" =~ ^[Yy]$ ]]; then
    bash "${SCRIPT_DIR}/get_wallpapers.sh"
else
    info "Skipping wallpapers. Run ./get_wallpapers.sh later, or add them manually."
fi
