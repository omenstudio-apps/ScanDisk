#!/usr/bin/env bash

#  ScanDisk — Installer / Runner
#  Usage: curl -fsSL https://raw.githubusercontent.com/omenstudio-apps/scandisk/main/install.sh | bash

if [ ! -t 0 ]; then
  exec bash <(curl -fsSL https://raw.githubusercontent.com/omenstudio-apps/scandisk/main/install.sh) </dev/tty
fi

reset=$'\033[0m'
bold=$'\033[1m'
pink=$'\033[38;2;255;105;235m'
cyan=$'\033[38;2;90;255;220m'
dim=$'\033[38;2;120;120;120m'

SCRIPT_URL="https://raw.githubusercontent.com/omenstudio-apps/scandisk/main/scandisk"
INSTALL_PATH="/usr/local/bin/scandisk"
TMP_FILE="/tmp/scandisk"

clear

echo ""
echo "${pink}  ____  _     _      ____                  ${reset}"
echo "${pink} |  _ \\(_)___| | __ / ___|  ___ __ _ _ __  ${reset}"
echo "${pink} | | | | / __| |/ / \\___ \\ / __/ _\` | '_ \\ ${reset}"
echo "${pink} | |_| | \\__ \\   <   ___) | (_| (_| | | | |${reset}"
echo "${pink} |____/|_|___/_|\\_\\ |____/ \\___\\__,_|_| |_|${reset}"
echo ""
echo "  ${cyan}${bold}Simple Disk Tree Style Directory Browser for MacOS${reset}"
echo ""
echo "  ${dim}────────────────────────────────────────────────────${reset}"
echo ""
echo "  ${pink}1.${reset} Run scan now ${dim}(no install)${reset}"
echo "  ${pink}2.${reset} Install ScanDisk ${dim}(run anytime with: scandisk)${reset}"
echo ""
printf "  ${cyan}Choose an option:${reset} "
read -r choice </dev/tty

echo ""

case "$choice" in
  1)
    echo "  ${pink}Downloading and running ScanDisk...${reset}"
    echo ""
    curl -fsSL "$SCRIPT_URL" -o "$TMP_FILE"
    chmod +x "$TMP_FILE"
    sudo "$TMP_FILE"
    rm -f "$TMP_FILE"
    ;;

  2)
    echo "  ${pink}================================${reset}"
    echo "  ${pink}Installing ScanDisk...${reset}"
    echo "  ${pink}================================${reset}"
    echo ""

    # download latest script
    echo "  ${dim}Downloading...${reset}"
    curl -fsSL "$SCRIPT_URL" -o "$TMP_FILE"

    # make executable
    chmod +x "$TMP_FILE"

    # move into place (require sudo)
    echo "  ${dim}Installing to ${INSTALL_PATH}...${reset}"
    sudo mv "$TMP_FILE" "$INSTALL_PATH"

    echo ""
    echo "  ${pink}================================${reset}"
    echo "  ${cyan}${bold}Installed successfully!${reset}"
    echo "  ${pink}Run it anytime using:${reset} ${cyan}${bold}scandisk${reset}"
    echo "  ${pink}================================${reset}"
    echo ""
    ;;

  *)
    echo "  ${dim}Invalid option. Please run again and choose 1 or 2.${reset}"
    echo ""
    exit 1
    ;;
esac
