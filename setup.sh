#!/bin/bash

clear

# Colors
RED="\033[1;31m"
GREEN="\033[1;32m"
CYAN="\033[1;36m"
RESET="\033[0m"

# ASCII Banner
echo -e "${CYAN}"
echo "██╗  ██╗ █████╗ ██╗  ██╗ █████╗ ███████╗██╗  ██╗██╗"
echo "██║ ██╔╝██╔══██╗██║ ██╔╝██╔══██╗██╔════╝██║  ██║██║"
echo "█████╔╝ ███████║█████╔╝ ███████║███████╗███████║██║"
echo "██╔═██╗ ██╔══██║██╔═██╗ ██╔══██║╚════██║██╔══██║██║"
echo "██║  ██╗██║  ██║██║  ██╗██║  ██║███████║██║  ██║██║"
echo "╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚═╝"
echo ""
echo "        KakashiX EC2 Setup Tool"
echo -e "${RESET}"

sleep 1

echo "1) Setup SSH (Enable root + password login)"
echo "2) Exit"
echo ""
read -p "Choose option: " choice

if [ "$choice" != "1" ]; then
    echo "Exiting..."
    exit 0
fi

echo ""
echo -e "${CYAN}Enter password for ROOT user:${RESET}"
read -s ROOTPASS
echo ""

if [ -z "$ROOTPASS" ]; then
    echo -e "${RED}Password cannot be empty!${RESET}"
    exit 1
fi

echo ""
echo -e "${GREEN}[*] Setting root password...${RESET}"
echo "root:$ROOTPASS" | sudo chpasswd

echo -e "${GREEN}[*] Updating SSH config...${RESET}"

# Modify sshd_config safely
sudo sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin yes/g' /etc/ssh/sshd_config
sudo sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/g' /etc/ssh/sshd_config

echo -e "${GREEN}[*] Restarting SSH service...${RESET}"
sudo systemctl restart ssh || sudo systemctl restart sshd

echo -e "${GREEN}[*] Verifying config...${RESET}"
sshd -T | grep -E "permitrootlogin|passwordauthentication"

echo ""
echo -e "${GREEN}✔ Setup completed!${RESET}"
echo ""
echo "Now you can login using:"
echo "User: root"
echo "Password: (your entered password)"
echo "IP: Your EC2 Public IP"
echo ""
