#!/bin/bash

disk_usage() {

while true
do

    show_header

    echo "========== Disk Usage Analysis =========="
    echo
    echo "1. Disk Usage Summary"
    echo "2. Directory Size"
    echo "3. Largest Files"
    echo "4. Largest Directories"
    echo "5. Find Large Files"
    echo "6. Back"
    echo

    read -rp "Select Option: " choice

    case $choice in

        1) disk_summary ;;
        2) directory_size ;;
        3) largest_files ;;
        4) largest_directories ;;
        5) large_files ;;
        6) break ;;

        *)
            error "Invalid Option"
            pause
            ;;
    esac

done

}

disk_summary() {

    show_header

    df -h

    log_activity "MODULE: Disk | ACTION: Disk Usage Summary"

    pause

}

directory_size() {

    show_header

    read -rp "Enter directory path: " directory

    if [[ ! -d "$directory" ]]
    then
        error "Directory not found."
        pause
        return
    fi

    du -sh "$directory"

    log_activity "MODULE: Disk | ACTION: Directory Size | DIRECTORY: $directory"

    pause

}

largest_files() {

    show_header

    find / -type f -exec du -h {} + 2>/dev/null | sort -hr | head -10

    log_activity "MODULE: Disk | ACTION: Largest Files"

    pause

}

largest_directories() {

    show_header

    du -ah / 2>/dev/null | sort -hr | head -10

    log_activity "MODULE: Disk | ACTION: Largest Directories"

    pause

}

large_files() {

    show_header

    read -rp "Enter minimum size (Example: 100M): " size

    find / -type f -size +"$size" 2>/dev/null

    log_activity "MODULE: Disk | ACTION: Find Large Files | SIZE: $size"

    pause

}


