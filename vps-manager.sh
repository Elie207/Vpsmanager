#!/bin/bash

# ==========================================
# COULEURS & STYLES (Ansi Escape Codes)
# ==========================================
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

# ==========================================
# FONCTIONS DE VÉRIFICATION DES STATUTS
# ==========================================
check_status() {
    local service_name=$1
    if systemctl is-active --quiet "$service_name" 2>/dev/null; then
        echo -e "${GREEN}(Active)${NC}"
    else
        echo -e "${RED}(Inactive)${NC}"
    fi
}

check_panel() {
    if [ -d "/usr/local/x-ui" ] || [ -d "/etc/x-ui" ]; then
        echo -e "${GREEN}(Installed)${NC}"
    else
        echo -e "${RED}(Not Installed)${NC}"
    fi
}

# ==========================================
# FONCTION : EN-TÊTE DYNAMIQUE SYSTEME
# ==========================================
draw_header() {
    clear
    # Récupération de l'OS
    local os_info=$(lsb_release -ds 2>/dev/null || cat /etc/os-release | grep "PRETTY_NAME" | cut -d'"' -f2)
    
    # Calcul de la RAM
    local mem_total=$(free -m | awk '/Mem:/ {print $2}')
    local mem_used=$(free -m | awk '/Mem:/ {print $3}')
    local mem_pct=$(awk -v u="$mem_used" -v t="$mem_total" 'BEGIN {print (u/t)*100}')
    mem_pct=$(printf "%.2f" "$mem_pct")
    
    # Calcul Uptime et Charge
    local sys_uptime=$(uptime -p | sed 's/up //')
    local sys_load=$(uptime | awk -F'load average:' '{print $2}' | cut -d',' -f1 | xargs)
    
    # Comptes utilisateurs (Exemple basé sur les comptes SSH système)
    local vps_users=$(awk -F: '$3 >= 1000 && $3 != 65534 {print $1}' /etc/passwd | wc -l)
    # Sessions en cours
    local online_sess=$(who | wc -l)

    echo -e "${CYAN}FirewallFalcon Manager | v4.0.0 Premium Edition${NC}"
    echo -e "${GREEN}---------------------------------------------------------------------${NC}"
    printf "${GREEN}%-10s${NC} %-25s | ${GREEN}%-15s${NC} %-20s\n" "OS" "${os_info:-Ubuntu}" "Uptime" "$sys_uptime"
    printf "${GREEN}%-10s${NC} %-25s | ${GREEN}%-15s${NC} %-20s\n" "Memory" "$mem_pct% Used" "Online Sessions" "$online_sess"
    printf "${GREEN}%-10s${NC} %-25s | ${GREEN}%-15s${NC} %-20s\n" "Users" "$vps_users Managed Accounts" "Sys Load (1m)" "$sys_load"
    echo -e "${GREEN}---------------------------------------------------------------------${NC}"
}

# ==========================================
# SOUS-MENU : GESTION DES UTILISATEURS
# ==========================================
menu_user_management() {
    while true; do
        draw_header
        echo -e "          ${PURPLE}[ USER MANAGEMENT ]${NC}"
        echo -e " [ 1 ] ➕ Create New User          [ 2 ] 🗑️  Delete User"
        echo -e " [ 3 ] 🔄 Renew User Account       [ 4 ] 🔒 Lock User Account"
        echo -e " [ 5 ] 🔓 Unlock User Account     [ 6 ] 📝 Edit User Details"
        echo -e " [ 7 ] 📜 List Managed Users       [ 8 ] 📄 Generate Client Config"
        echo -e " [ 9 ] 🧪 Create Trial Account     [ 10 ] 📊 View User Bandwidth"
        echo -e " [ 11 ] 👥 Bulk Create Users"
        echo ""
        echo -e " [ 0 ] ↩️  Return"
        echo -e "${GREEN}---------------------------------------------------------------------${NC}"
        read -p "Select an option: " user_opt
        
        case $user_opt in
            1) echo "Action : Création utilisateur..."; sleep 2 ;;
            2) echo "Action : Suppression utilisateur..."; sleep 2 ;;
            0) break ;;
            *) echo -e "${RED}Option invalide${NC}"; sleep 1 ;;
         Harlowesac
    done
}

# ==========================================
# MENU PRINCIPAL (TUNNELLING & PROTOCOLS)
# ==========================================
while true; do
    draw_header
    
    echo -e "          ${PURPLE}[ PROTOCOL & PANEL MANAGEMENT ]${NC}"
    echo -e " --- TUNNELLING PROTOCOLS ---"
    echo -e " [ 1 ] 🚀 Install badvpn (UDP 7300)             $(check_status badvpn)"
    echo -e " [ 2 ] 🗑️  Uninstall badvpn"
    echo -e " [ 3 ] 🔌 Install udp-custom                    $(check_status udp-custom)"
    echo -e " [ 4 ] 🗑️  Uninstall udp-custom"
    echo -e " [ 5 ] 🔒 Install HAProxy Edge Stack (80/443)   $(check_status haproxy)"
    echo -e " [ 6 ] 🗑️  Uninstall HAProxy Edge Stack"
    echo -e " [ 7 ] 🛰️  Install/View DNSTT (Port 53)         $(check_status dnstt)"
    echo -e " [ 8 ] 🗑️  Uninstall DNSTT"
    echo -e " [ 9 ] 🦅 Install Falcon Proxy (Websockets)     $(check_status falcon-proxy)"
    echo -e " [ 10 ] 🗑️ Uninstall Falcon Proxy"
    echo -e " [ 11 ] 🌐 Install/Manage Internal Nginx        $(check_status nginx)"
    echo -e " [ 14 ] 🛡️  Install ZiVPN (UDP 5667)             $(check_status zivpn)"
    echo -e " [ 15 ] 🗑️  Uninstall ZiVPN"
    
    echo -e " --- MANAGEMENT PANELS ---"
    echo -e " [ 12 ] 📊 Install X-UI / 3X-UI Panel           $(check_panel)"
    echo -e " [ 13 ] 🗑️  Uninstall X-UI / 3X-UI Panel"
    
    echo -e " --- SHORTCUTS ---"
    echo -e " [ 20 ] 👥 Go to User Management Menu"
    echo ""
    echo -e " [ 0 ] ❌ Exit"
    echo -e "${GREEN}---------------------------------------------------------------------${NC}"
    read -p "Select an option: " main_opt
    
    case $main_opt in
        1)
            echo "Installation de badvpn..."
            # Exemple de script d'installation réel pour badvpn :
            # wget -O /usr/local/bin/badvpn-udpgw "https://github.com"
            # chmod +x /usr/local/bin/badvpn-udpgw
            sleep 2
            ;;
        12)
            echo "Installation du panel 3X-UI..."
            # Commande officielle d'installation de 3X-UI
            # bash <(curl -Ls https://githubusercontent.com)
            sleep 2
            ;;
        20)
            menu_user_management
            ;;
        0)
            echo -e "${YELLOW}Fermeture du gestionnaire.${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}Option invalide !${NC}"
            sleep 1
            ;;
    esac
done
