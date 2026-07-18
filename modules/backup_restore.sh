#!/bin/bash

backup_restore() {

while true
do

    show_header

    echo "========== Backup & Restore =========="
    echo
    echo "1. Create Backup"
    echo "2. Restore Backup"
    echo "3. View Available Backups"
    echo "4. Delete Backup"
    echo "5. Back"
    echo

    read -rp "Select Option: " choice

    case $choice in

        1) create_backup ;;
        2) restore_backup ;;
        3) list_backups ;;
        4) delete_backup ;;
        5) break ;;

        *)
            error "Invalid Option"
            pause
            ;;
    esac

done

}

create_backup() {

    show_header

    read -rp "Enter directory to backup: " source

    if [[ ! -d "$source" ]]
    then
        error "Directory does not exist."
        pause
        return
    fi

    backup_name=$(basename "$source")_$(date +%Y%m%d_%H%M%S).tar.gz

    tar -czf "$BACKUP_DIR/$backup_name" "$source"

    if [[ $? -eq 0 ]]
    then
        success "Backup created successfully."

        echo
        echo "Backup File:"
        echo "$BACKUP_DIR/$backup_name"

        log_activity "MODULE: Backup | ACTION: Create Backup | SOURCE: $source | FILE: $backup_name | STATUS: SUCCESS"

    else

        error "Backup failed."

    fi

    pause

}

restore_backup() {

    show_header

    echo "Available Backups:"
    ls -1 "$BACKUP_DIR"

    echo

    read -rp "Enter backup file name: " backup_file
    read -rp "Enter restore destination: " destination

    if [[ ! -f "$BACKUP_DIR/$backup_file" ]]
    then
        error "Backup file not found."
        pause
        return
    fi

    if [[ ! -d "$destination" ]]
    then
        error "Destination directory does not exist."
        pause
        return
    fi

    tar -xzf "$BACKUP_DIR/$backup_file" -C "$destination"

    if [[ $? -eq 0 ]]
    then
        success "Backup restored successfully."

        log_activity "MODULE: Backup | ACTION: Restore Backup | FILE: $backup_file | DESTINATION: $destination | STATUS: SUCCESS"
    else
        error "Restore failed."
    fi

    pause
}

list_backups() {

    show_header

    echo "========== Available Backups =========="

    echo

    if [[ -z "$(ls -A "$BACKUP_DIR")" ]]
    then
        echo "No backups available."
    else
        ls -lh "$BACKUP_DIR"
    fi

    pause

}

delete_backup() {

    show_header

    echo "Available Backups:"
    ls -1 "$BACKUP_DIR"

    echo

    read -rp "Enter backup file name: " backup_file

    if [[ ! -f "$BACKUP_DIR/$backup_file" ]]
    then
        error "Backup file not found."
        pause
        return
    fi

    if ! confirm_action "Delete backup '$backup_file'?"
    then
        echo "Operation cancelled."
        pause
        return
    fi

    rm "$BACKUP_DIR/$backup_file"

    if [[ $? -eq 0 ]]
    then
        success "Backup deleted successfully."

        log_activity "MODULE: Backup | ACTION: Delete Backup | FILE: $backup_file | STATUS: SUCCESS"
    else
        error "Failed to delete backup."
    fi

    pause

}
