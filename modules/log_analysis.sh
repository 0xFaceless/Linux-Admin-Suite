#!/bin/bash

log_analysis() {

while true
do
    show_header

    echo "========== Log Analysis =========="
    echo
    echo "1. View Activity Log"
    echo "2. Search Log"
    echo "3. Last 20 Entries"
    echo "4. Clear Log"
    echo "5. Back"
    echo

    read -rp "Select Option: " choice

    case $choice in

        1) view_log ;;
        2) search_log ;;
        3) last_entries ;;
        4) clear_log ;;
        5) break ;;

        *)
            error "Invalid Option"
            pause
            ;;
    esac

done

}

view_log() {

    show_header

    if [[ ! -f "$LOG_FILE" ]]
    then
        error "Log file not found."
    else
        cat "$LOG_FILE"
    fi

    pause
}

search_log() {

    show_header

    read -rp "Enter keyword: " keyword

    grep -i "$keyword" "$LOG_FILE"

    if [[ $? -ne 0 ]]
    then
        error "No matching records found."
    fi

    pause
}

last_entries() {

    show_header

    tail -20 "$LOG_FILE"

    pause
}

clear_log() {

    show_header

    if ! confirm_action "Clear activity log?"
    then
        return
    fi

    > "$LOG_FILE"

    success "Log cleared successfully."

    log_activity "Activity log cleared."

    pause
}


