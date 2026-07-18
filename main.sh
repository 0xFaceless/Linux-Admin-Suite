#!/bin/bash

# =============================================================
# Script  : Linux Administration Automation Suite (main.sh)
# Purpose : Main entry point and dashboard controller for the
#           Linux Administration Automation Suite. Sources config,
#           utility modules, features, and displays the main menu.
# Usage   : sudo ./main.sh
# =============================================================

# ---- Load Global Configurations ----
if [ -f "config/config.conf" ]; then
    source config/config.conf
else
    echo "[Error] Configuration file config/config.conf not found!"
    exit 1
fi

# ---- Load Shared Helper Utility Module ----
if [ -f "modules/common.sh" ]; then
    source modules/common.sh
else
    echo "[Error] Core utility module modules/common.sh not found!"
    exit 1
fi

# ---- Load Feature Modules ----
for module in user_management file_management backup_restore service_monitor \
              process_management package_management network_diagnostics \
              disk_usage system_health log_analysis report_generation; do
    if [ -f "modules/${module}.sh" ]; then
        source "modules/${module}.sh"
    else
        error "Module modules/${module}.sh is missing!"
        exit 1
    fi
done

# ---- System Initialization ----
# Dynamically create logs, reports, restore, and backup directories
initialize

# ---- Root Access Check ----
# Elevate or exit if not run as root
check_root

# ---- Live Administration Dashboard ----
# Displays real-time critical system stats at the top of the menu screen
show_dashboard() {
    hostname=$(hostname)
    uptime_info=$(uptime -p)
    
    # Calculate CPU usage: 100% minus idle CPU
    cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2+$4)"%"}')
    
    # Calculate Memory usage percentage
    memory_usage=$(free | awk '/Mem:/ {printf("%.0f%%", $3/$2 * 100)}')
    
    # Root partition disk usage
    disk_usage=$(df -h / | awk 'NR==2 {print $5}')
    
    # Counts currently logged-in users
    active_users=$(who | wc -l)
    
    # Counts active services managed by systemd
    running_services=$(systemctl list-units --type=service --state=running | grep ".service" | wc -l)

    # Simple network connection check to public DNS
    if ping -c 1 8.8.8.8 &>/dev/null
    then
        network="Connected"
    else
        network="Disconnected"
    fi

    echo "Hostname          : $hostname"
    echo "Uptime            : $uptime_info"
    echo "CPU Usage         : $cpu_usage"
    echo "Memory Usage      : $memory_usage"
    echo "Disk Usage        : $disk_usage"
    echo "Active Users      : $active_users"
    echo "Running Services  : $running_services"
    echo "Network Status    : $network"
}

# ---- Central Navigation Menu ----
# Infinite loop presenting interactive admin options
main_menu() {
    while true
    do
        show_header
        show_dashboard
        echo
        echo "=========================================================="
        echo "1. User Management"
        echo "2. File & Directory Management"
        echo "3. Backup & Restore"
        echo "4. Service Monitoring"
        echo "5. Process Management"
        echo "6. Package Management"
        echo "7. Network Diagnostics"
        echo "8. Disk Usage Analysis"
        echo "9. System Health Check"
        echo "10. Log Analysis"
        echo "11. Report Generation"
        echo "12. Exit"
        echo "=========================================================="
        echo

        read -rp "Select Option: " option

        case $option in
            1)  user_management ;;
            2)  file_management ;;
            3)  backup_restore ;;
            4)  service_monitor ;;
            5)  process_management ;;
            6)  package_management ;;
            7)  network_diagnostics ;;
            8)  disk_usage ;;
            9)  system_health ;;
            10) log_analysis ;;
            11) report_generation ;;
            12)
                echo
                echo "Thank you for using Linux Administration Automation Suite."
                exit 0
                ;;
            *)
                error "Invalid Menu Option."
                pause
                ;;
        esac
    done
}

# Start the application
main_menu
