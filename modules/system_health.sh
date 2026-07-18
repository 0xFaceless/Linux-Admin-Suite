#!/bin/bash

system_health() {

while true
do
    show_header

    echo "========== System Health Check =========="
    echo
    echo "1. Complete Health Check"
    echo "2. CPU Usage"
    echo "3. Memory Usage"
    echo "4. Disk Usage"
    echo "5. System Uptime"
    echo "6. Active Users"
    echo "7. Running Services"
    echo "8. Network Status"
    echo "9. Back"
    echo

    read -rp "Select Option: " choice

    case $choice in
        1) health_check ;;
        2) cpu_usage ;;
        3) memory_usage ;;
        4) disk_usage_status ;;
        5) uptime_status ;;
        6) active_users ;;
        7) running_services_status ;;
        8) network_status ;;
        9) break ;;
        *)
            error "Invalid Option"
            pause
            ;;
    esac

done

}

health_check() {

    show_header

    echo "========== System Health =========="
    echo

    cpu_usage

    echo

    memory_usage

    echo

    disk_usage_status

    echo

    uptime_status

    echo

    active_users

    echo

    running_services_status

    echo

    network_status

    log_activity "MODULE: Health | ACTION: Complete Health Check"

    pause

}

cpu_usage() {

    echo "CPU Usage"

    top -bn1 | grep "Cpu(s)"

    pause
}

memory_usage() {

    echo "Memory Usage"

    free -h

    pause
}

disk_usage_status() {

    echo "Disk Usage"

    df -h

    pause
}

uptime_status() {

    echo "System Uptime"

    uptime

    pause
}

active_users() {

    echo "Logged-in Users"

    who

   pause
}

running_services_status() {

    echo "Running Services"

    systemctl list-units --type=service --state=running | head -20

    pause
}

network_status() {

    echo "Network Status"

    if ping -c 1 8.8.8.8 &>/dev/null
    then
        echo "Connected"
    else
        echo "Disconnected"
    fi

    pause
}

