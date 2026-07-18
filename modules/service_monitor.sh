#!/bin/bash

service_monitor() {

while true
do

    show_header

    echo "========== Service Monitoring =========="
    echo
    echo "1. View Running Services"
    echo "2. Check Service Status"
    echo "3. Start Service"
    echo "4. Stop Service"
    echo "5. Restart Service"
    echo "6. Enable Service"
    echo "7. Disable Service"
    echo "8. Back"
    echo

    read -rp "Select Option: " choice

    case $choice in

        1) running_services ;;
        2) service_status ;;
        3) start_service ;;
        4) stop_service ;;
        5) restart_service ;;
        6) enable_service ;;
        7) disable_service ;;
        8) break ;;

        *)
            error "Invalid Option"
            pause
            ;;
    esac

done

}

running_services() {

    show_header

    systemctl list-units --type=service --state=running

    log_activity "MODULE: Service | ACTION: View Running Services"

    pause
}

service_status() {

    show_header

    read -rp "Enter service name: " service

    systemctl status "$service" --no-pager

    log_activity "MODULE: Service | ACTION: Check Status | SERVICE: $service"

    pause
}

start_service() {

    show_header

    read -rp "Enter service name: " service

    systemctl start "$service"

    if [[ $? -eq 0 ]]
    then
        success "Service started successfully."

        log_activity "MODULE: Service | ACTION: Start | SERVICE: $service | STATUS: SUCCESS"
    else
        error "Failed to start service."
    fi

    pause
}

stop_service() {

    show_header

    read -rp "Enter service name: " service

    if ! confirm_action "Stop service '$service'?"
    then
        echo "Operation cancelled."
        pause
        return
    fi

    systemctl stop "$service"

    if [[ $? -eq 0 ]]
    then
        success "Service stopped."

        log_activity "MODULE: Service | ACTION: Stop | SERVICE: $service | STATUS: SUCCESS"
    else
        error "Failed to stop service."
    fi

    pause
}

restart_service() {

    show_header

    read -rp "Enter service name: " service

    if ! confirm_action "Restart service '$service'?"
    then
        echo "Operation cancelled."
        pause
        return
    fi

    if systemctl restart "$service"
    then
        success "Service restarted successfully."

        log_activity "MODULE: Service | ACTION: Restart Service | SERVICE: $service | STATUS: SUCCESS"
    else
        error "Failed to restart service."
    fi

    pause

}

enable_service() {

    show_header

    read -rp "Enter service name: " service

    if systemctl enable "$service"
    then
        success "Service enabled successfully."

        log_activity "MODULE: Service | ACTION: Enable Service | SERVICE: $service | STATUS: SUCCESS"
    else
        error "Failed to enable service."
    fi

    pause

}

disable_service() {

    show_header

    read -rp "Enter service name: " service

    if ! confirm_action "Disable service '$service'?"
    then
        echo "Operation cancelled."
        pause
        return
    fi

    if systemctl disable "$service"
    then
        success "Service disabled successfully."

        log_activity "MODULE: Service | ACTION: Disable Service | SERVICE: $service | STATUS: SUCCESS"
    else
        error "Failed to disable service."
    fi

    pause

}
