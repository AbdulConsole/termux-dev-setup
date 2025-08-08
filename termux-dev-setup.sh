#!/data/data/com.termux/files/usr/bin/bash
# Termux Dev Setup Script - v1.0
# Author: Your Name
# GitHub: https://github.com/yourusername/termux-dev-setup
# License: MIT
# Description: Quickly install complete dev stacks in Termux.

######################################
#  Colors
######################################
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
RED="\033[1;31m"
RESET="\033[0m"

######################################
#  ASCII Banner
######################################
banner() {
    echo -e "${GREEN}"
    echo "╔════════════════════════════════╗"
    echo "║     Termux Dev Setup Tool      ║"
    echo "║    Install Dev Stacks Fast     ║"
    echo "╚════════════════════════════════╝"
    echo "		@abdulconsole"
    echo -e "${RESET}"
}

######################################
#  Environment Check
######################################
check_termux() {
    if [ -z "$PREFIX" ] || [[ "$PREFIX" != *"com.termux"* ]]; then
        echo -e "${RED}[✘] This script must be run in Termux.${RESET}"
        exit 1
    fi
}

######################################
#  Update System
######################################
update_system() {
    echo -e "${YELLOW}[+] Updating Termux packages...${RESET}"
    apt update && apt upgrade -y || {
        echo -e "${RED}[✘] Failed to update packages.${RESET}"
        exit 1
    }
}

######################################
#  Install Functions
######################################
install_python() {
    echo -e "${GREEN}[*] Installing Python Dev Stack...${RESET}"
    apt install -y python python-pip || exit 1
}

install_node() {
    echo -e "${GREEN}[*] Installing Node.js Dev Stack...${RESET}"
    apt install -y nodejs yarn || exit 1
}

install_go() {
    echo -e "${GREEN}[*] Installing Go Dev Stack...${RESET}"
    apt install -y golang git || exit 1
}

install_java() {
    echo -e "${GREEN}[*] Installing Java Dev Stack...${RESET}"
    apt install -y openjdk-17 gradle maven || exit 1
}

install_web() {
    echo -e "${GREEN}[*] Installing Web Dev Stack...${RESET}"
    apt install -y apache2 php mariadb || exit 1
}

######################################
#  Main Menu
######################################
main_menu() {
    while true; do
        banner
        echo -e "${YELLOW}Select a development stack to install:${RESET}"
        echo "1) Python Dev"
        echo "2) Node.js Dev"
        echo "3) Go Dev"
        echo "4) Java Dev"
        echo "5) Web Dev"
        echo "6) Install All"
        echo "0) Exit"
        read -p "Enter choice: " choice

        case $choice in
            1) update_system; install_python ;;
            2) update_system; install_node ;;
            3) update_system; install_go ;;
            4) update_system; install_java ;;
            5) update_system; install_web ;;
            6) update_system; install_python; install_node; install_go; install_java; install_web ;;
            0) echo -e "${GREEN}Bye!${RESET}"; exit 0 ;;
            *) echo -e "${RED}[!] Invalid choice, try again.${RESET}" ;;
        esac

        echo -e "${GREEN}[✔] Installation complete!${RESET}"
        read -p "Press Enter to return to menu..."
    done
}

######################################
#  Run Script
######################################
check_termux
main_menu
