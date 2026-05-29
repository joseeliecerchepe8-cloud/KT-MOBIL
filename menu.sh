#!/bin/bash
AZUL='\033[1;34m'
VERDE='\033[1;32m'
NC='\033[0m'
while true; do
    clear
    printf "${AZUL}"
    figlet -f slant "KT MOBIL"
    printf "${NC}------------------------------------------\n"
    printf "\({VERDE} Bienvenido, KT MODZ | Panel de Control\){NC}\n"
    printf "------------------------------------------\n"
    printf "1) 🔍 Escaneo de Red\n"
    printf "2) 📱 Info Sistema\n"
    printf "3) 🕶️  Matrix\n"
    printf "4) 🌐 Ping Google\n"
    printf "5) 🚪 Salir\n"
    printf "------------------------------------------\n"
    read -p "Elegí [1-5]: " opcion
    case $opcion in
        1) printf "\({AZUL}Escaneando...\){NC}\n"; nmap -F 192.168.0.0/24; read -p "Enter..."; ;;
        2) neofetch; read -p "Enter..."; ;;
        3) cmatrix -s; ;;
        4) ping -c 4 google.com; read -p "Enter..."; ;;
        5) exit 0; ;;
        *) printf "Opción inválida\n"; sleep 1; ;;
    esac
done
