#!/usr/bin/bash
#=======================================#
#     Termux Auto Setup Script
#     Created & Modified By: MAHID
#     GitHub: https://github.com/mahidxyz
#=======================================#

# Colors
g="\e[1;92m"
c="\e[1;96m"
o="\e[0m"

clear
echo -e "$g╔════════════════════════════════╗"
echo -e "$g║     Termux Setup By MAHID     ║"
echo -e "$g╚════════════════════════════════╝$o"
echo ""

# Username Input
read -p $' \e[1;92m Enter Your Username : \e[1;96m ' user

echo ""
echo -e "$g Please wait... Installing Packages... $o"
echo ""

# Packages install
apt update && apt upgrade -y
pkg install figlet -y
pkg install python -y
pkg install python2 -y
pip install pyfiglet
pip install termcolor
pkg install ncurses-utils -y
pkg install ruby -y
gem install lolcat -y

figlet -f big "Wait" | lolcat

# Clone Mahid GitHub Setup Repo
git clone https://github.com/mahidxyz/Mahid-Setup

# Replace Username in Files
sed 's+THBD+'$user'+g' Mahid-Setup/bash.bashrc > /data/data/com.termux/files/usr/etc/bash.bashrc
sed 's+THBD+'$user'+g' Mahid-Setup/wlc.py > /data/data/com.termux/files/usr/etc/wlc.py

# Remove downloaded repo
rm -rf Mahid-Setup

clear
figlet -f big "MAHID" | lolcat
echo ""
echo -e "$g Setup Completed Successfully!$o"
echo -e "$c Enjoy Your Custom Termux Experience $o"
echo ""
echo -e "$g GitHub Repo: $c https://github.com/mahidxyz/Mahid-Setup $o"
echo -e "$g Script Modified By: $c MAHID (It's Mahid G) $o"
echo -e "$g Telegram: $c @mahidxyz $o"
echo ""
