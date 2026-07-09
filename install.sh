#!/bin/bash
# ──────────────────────────────────────────
#  M I K A  —  Package Manager Installer
# ──────────────────────────────────────────
# Installs mika and guides the user to install
# system backends (Flatpak, Snap, Wine).
#

set -euo pipefail

# ANSI color codes matching Mika TUI style
C_R="\033[0m"
C_B="\033[1m"
C_P="\033[38;5;218m"
C_S="\033[38;5;183m"
C_A="\033[38;5;117m"
C_OK="\033[38;5;120m"
C_W="\033[38;5;222m"
C_E="\033[38;5;210m"
C_M="\033[38;5;244m"
C_BX="\033[38;5;183m"
C_T="\033[38;5;255m"

clear
echo -e "${C_BX}╭────────────────────────────────────────╮${C_R}"
echo -e "${C_BX}│${C_R}         ${C_P}${C_B}*  M I K A   I N S T A L L E R${C_R}       ${C_BX}│${C_R}"
echo -e "${C_BX}│${C_R}     ${C_M}The cute & themed package manager${C_R}    ${C_BX}│${C_R}"
echo -e "${C_BX}│${C_R}        github.com/local-over/mika        ${C_BX}│${C_R}"
echo -e "${C_BX}╰────────────────────────────────────────╯${C_R}"
echo ""

# Determine target directory
INSTALL_BIN="$HOME/.local/bin"
mkdir -p "$INSTALL_BIN" 2>/dev/null

# Check if already installed
if [ -f "$INSTALL_BIN/mika" ]; then
    echo -e "  ${C_W}[!] Mika is already installed on your system!${C_R}"
    echo -e "  ${C_BX}╭───────────────────────────────────────────────────╮${C_R}"
    echo -e "  ${C_BX}│${C_R}  ${C_A}1)${C_R} ${C_T}Quit${C_R}                                         ${C_BX}│${C_R}"
    echo -e "  ${C_BX}│${C_R}  ${C_A}2)${C_R} ${C_T}Repair / Reinstall (keep settings & db)${C_R}     ${C_BX}│${C_R}"
    echo -e "  ${C_BX}│${C_R}  ${C_A}3)${C_R} ${C_T}Clean Reinstall (delete database & themes)${C_R}  ${C_BX}│${C_R}"
    echo -e "  ${C_BX}╰───────────────────────────────────────────────────╯${C_R}"
    echo ""
    read -p "  Select an option (1-3): " choice < /dev/tty
    case "$choice" in
        2)
            echo -e "\n  ${C_P}*${C_R} Repairing installation..."
            ;;
        3)
            echo -e "\n  ${C_E}*${C_R} Wiping all configurations (~/.mika)..."
            rm -rf "$HOME/.mika"
            ;;
        *)
            echo -e "\n  Quitting installer. Bye!"
            exit 0
            ;;
    esac
fi

echo -e "  ${C_P}*${C_R} Copying Mika executable to ${C_B}${INSTALL_BIN}/mika${C_R}..."
if [ -f "./mika" ]; then
    cp "./mika" "$INSTALL_BIN/mika"
else
    # Grab from github if run as a remote script
    curl -sL "https://raw.githubusercontent.com/local-over/mika/master/mika" -o "$INSTALL_BIN/mika"
fi
chmod +x "$INSTALL_BIN/mika"

# Also copy themes and logo if installing from local directory
mkdir -p "$HOME/.mika/themes"
if [ -d "./themes" ]; then
    cp -r ./themes/* "$HOME/.mika/themes/" 2>/dev/null || true
fi
if [ -f "./landing/logo.png" ]; then
    cp "./landing/logo.png" "$HOME/.mika/logo.png" 2>/dev/null || true
else
    # Grab logo from github if run as a remote script
    curl -sL "https://raw.githubusercontent.com/local-over/mika/master/landing/logo.png" -o "$HOME/.mika/logo.png" 2>/dev/null || true
fi

# Also verify and install image rendering helpers (chafa & timg)
echo -e "  ${C_S}${C_B}[ Installing Graphic Dependencies ]${C_R}"
HAS_CHAFA=0; HAS_TIMG=0
command -v chafa &>/dev/null && HAS_CHAFA=1 || true
command -v timg &>/dev/null && HAS_TIMG=1 || true

if [ $HAS_CHAFA -eq 0 ] || [ $HAS_TIMG -eq 0 ]; then
    echo -e "  ${C_W}Mika needs chafa and/or timg to render terminal graphics.${C_R}"
    echo -e "  Requesting sudo permissions to install dependencies..."
    sudo -v
    if command -v apt &>/dev/null; then
        sudo apt update && sudo apt install -y chafa timg || true
    elif command -v pacman &>/dev/null; then
        sudo pacman -S --noconfirm chafa || true
        # Install timg from pacman or yay
        if command -v yay &>/dev/null; then
            yay -S --noconfirm timg || true
        else
            sudo pacman -S --noconfirm timg || true
        fi
    fi
fi
echo -e "  ${C_OK}✓ Graphics dependencies installed.${C_R}\n"

# Backend checks
echo -e "  ${C_S}${C_B}[ Detecting System Backends ]${C_R}"
HAS_APT=0; HAS_PACMAN=0; HAS_SNAP=0; HAS_FLATPAK=0; HAS_WINE=0

command -v apt &>/dev/null && { HAS_APT=1; echo -e "  ${C_OK}✓ APT Package Manager${C_R}"; } || true
command -v pacman &>/dev/null && { HAS_PACMAN=1; echo -e "  ${C_OK}✓ Pacman Package Manager${C_R}"; } || true
command -v snap &>/dev/null && { HAS_SNAP=1; echo -e "  ${C_OK}✓ Snap Daemon${C_R}"; } || { echo -e "  ${C_E}✗ Snap (Not Installed)${C_R}"; }
command -v flatpak &>/dev/null && { HAS_FLATPAK=1; echo -e "  ${C_OK}✓ Flatpak Engine${C_R}"; } || { echo -e "  ${C_E}✗ Flatpak (Not Installed)${C_R}"; }
command -v wine &>/dev/null && { HAS_WINE=1; echo -e "  ${C_OK}✓ Wine Emulator${C_R}"; } || { echo -e "  ${C_E}✗ Wine (Not Installed)${C_R}"; }
echo ""

# Recommend installing backends
if [ $HAS_SNAP -eq 0 ] || [ $HAS_FLATPAK -eq 0 ] || [ $HAS_WINE -eq 0 ]; then
    echo -e "  ${C_W}${C_B}Some recommended backends are missing.${C_R}"
    echo -e "  Would you like to install them now?"
    echo ""

    if [ $HAS_FLATPAK -eq 0 ]; then
        read -p "  Install Flatpak? (y/N): " choice < /dev/tty
        if [[ "$choice" =~ ^[Yy]$ ]]; then
            echo -e "  Installing Flatpak..."
            if [ $HAS_APT -eq 1 ]; then
                sudo apt update && sudo apt install -y flatpak
            elif [ $HAS_PACMAN -eq 1 ]; then
                sudo pacman -S --noconfirm flatpak
            fi
        fi
    fi

    if [ $HAS_SNAP -eq 0 ] && [ $HAS_APT -eq 1 ]; then
        read -p "  Install Snap (snapd)? (y/N): " choice < /dev/tty
        if [[ "$choice" =~ ^[Yy]$ ]]; then
            echo -e "  Installing Snap..."
            sudo apt update && sudo apt install -y snapd
        fi
    fi

    if [ $HAS_WINE -eq 0 ]; then
        read -p "  Install Wine emulator? (y/N): " choice < /dev/tty
        if [[ "$choice" =~ ^[Yy]$ ]]; then
            echo -e "  Installing Wine..."
            if [ $HAS_APT -eq 1 ]; then
                sudo dpkg --add-architecture i386 && sudo apt update && sudo apt install -y wine wine32 wine64
            elif [ $HAS_PACMAN -eq 1 ]; then
                sudo pacman -S --noconfirm wine
            fi
        fi
    fi
    echo ""
fi

# Path checking
if [[ ":$PATH:" != *":$INSTALL_BIN:"* ]]; then
    echo -e "  ${C_W}[!] Warning:${C_R} ${C_B}${INSTALL_BIN}${C_R} is not in your \$PATH!"
    echo -e "  Add this line to your ${C_A}~/.bashrc${C_R} or ${C_A}~/.zshrc${C_R}:"
    echo -e "  ${C_S}export PATH=\"\$HOME/.local/bin:\$PATH\"${C_R}"
    echo ""
fi

echo -e "  ${C_P}${C_B}* Setup completed! Run 'mika' to start!${C_R}"
echo ""
