#!/bin/bash

process_management() {

while true
do

    show_header

    echo "========== Process Management =========="
    echo
    echo "1. View Running Processes"
    echo "2. Search Process"
    echo "3. Kill Process"
    echo "4. Change Process Priority"
    echo "5. Top 10 CPU Processes"
    echo "6. Top 10 Memory Processes"
    echo "7. Back"
    echo

    read -rp "Select Option: " choice

    case $choice in

        1) view_processes ;;
        2) search_process ;;
        3) kill_process ;;
        4) renice_process ;;
        5) top_cpu ;;
        6) top_memory ;;
        7) break ;;

        *)
            error "Invalid Option"
            pause
            ;;
    esac

done

}

view_processes() {

    show_header

    ps -ef

    log_activity "MODULE: Process | ACTION: View Processes"

    pause

}

search_process() {

    show_header

    read -rp "Enter process name: " pname

    pgrep -a "$pname"

    if [[ $? -eq 0 ]]
    then
        log_activity "MODULE: Process | ACTION: Search | PROCESS: $pname | STATUS: FOUND"
    else
        error "Process not found."

        log_activity "MODULE: Process | ACTION: Search | PROCESS: $pname | STATUS: NOT FOUND"
    fi

    pause

}

kill_process() {

    show_header

    read -rp "Enter PID: " pid

    if ! kill -0 "$pid" 2>/dev/null
    then
        error "Invalid PID."
        pause
        return
    fi

    if ! confirm_action "Kill process $pid?"
    then
        echo "Operation cancelled."
        pause
        return
    fi

    if kill "$pid"
    then
        success "Process terminated."

        log_activity "MODULE: Process | ACTION: Kill | PID: $pid | STATUS: SUCCESS"
    else
        error "Failed to kill process."
    fi

    pause

}

renice_process() {

    show_header

    read -rp "Enter PID: " pid
    read -rp "Enter new priority (-20 to 19): " priority

    if renice "$priority" -p "$pid"
    then
        success "Priority updated."

        log_activity "MODULE: Process | ACTION: Renice | PID: $pid | PRIORITY: $priority | STATUS: SUCCESS"
    else
        error "Failed to update priority."
    fi

    pause

}
top_cpu() {

    show_header

    ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -11

    log_activity "MODULE: Process | ACTION: Top CPU Processes"

    pause

}
top_memory() {

    show_header

    ps -eo pid,user,%cpu,%mem,comm --sort=-%mem | head -11

    log_activity "MODULE: Process | ACTION: Top Memory Processes"

    pause

}
