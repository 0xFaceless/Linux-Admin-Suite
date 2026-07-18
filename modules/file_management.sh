#!/bin/bash

#file manager

file_management() {

while true
do

    show_header

    echo "========== File & Directory Management =========="
    echo
    echo "1. Create File"
    echo "2. Delete File"
    echo "3. Copy File"
    echo "4. Move File"
    echo "5. Rename File"
    echo "6. Create Directory"
    echo "7. Delete Directory"
    echo "8. Search File"
    echo "9. Change Permissions"
    echo "10. Change Ownership"
    echo "11. Back"
    echo

    read -rp "Select Option: " choice

    case $choice in

        1) create_file ;;
        2) delete_file ;;
        3) copy_file ;;
        4) move_file ;;
        5) rename_file ;;
        6) create_directory ;;
        7) delete_directory ;;
        8) search_file ;;
        9) change_permission ;;
        10) change_owner ;;
        11) break ;;

        *)
            error "Invalid Option"
            pause
            ;;
    esac

done

}

# create  a file
create_file() {

    show_header

    read -rp "enter file name (with path): " filename

    if [[ -z "$filename" ]]
    then
        error "file name cannot be empty."
        pause
        return
    fi

    if [[ -f "$filename" ]]
    then
        error "file already exists."
        pause
        return
    fi

    touch "$filename"

    if [[ $? -eq 0 ]]
    then
        success "file created successfully."
        log_activity "MODULE: File Management | ACTION: Create File | FILE: $filename | STATUS: SUCCESS"
    else
        error "failed to create file."
    fi

    pause
}

#delete a file
delete_file() {
    
    show_header

    read -rp "Enter file name (with path): " filename

    # Check if input is empty
    if [[ -z "$filename" ]]
    then
        error "File name cannot be empty."
        pause
        return
    fi

    # Check if file exists
    if [[ ! -f "$filename" ]]
    then
        error "File does not exist."
        pause
        return
    fi

    # Confirmation
    if ! confirm_action "Are you sure you want to delete '$filename'?"
    then
        echo "Operation cancelled."
        pause
        return
    fi

    # Delete file
    rm "$filename"

    if [[ $? -eq 0 ]]
    then
        success "File deleted successfully."
        log_activity "MODULE: File Management | ACTION: Delete File | FILE: $filename | STATUS: SUCCESS"
    else
        error "Failed to delete file."
    fi

    pause
}

copy_file() {

    show_header

    read -rp "Enter source file: " source_file
    read -rp "Enter destination path: " destination

    if [[ ! -f "$source_file" ]]
    then
        error "Source file does not exist."
        pause
        return
    fi

    cp "$source_file" "$destination"

    if [[ $? -eq 0 ]]
    then
        success "File copied successfully."
        log_activity "MODULE: File Management | ACTION: Copy File | SOURCE: $source_file | DESTINATION: $destination | STATUS: SUCCESS"
    else
        error "Failed to copy file."
    fi

    pause
}

move_file() {

    show_header

    read -rp "Enter source file: " source_file
    read -rp "Enter destination path: " destination

    if [[ ! -f "$source_file" ]]
    then
        error "Source file does not exist."
        pause
        return
    fi

    mv "$source_file" "$destination"

    if [[ $? -eq 0 ]]
    then
        success "File moved successfully."
        log_activity "MODULE: File Management | ACTION: Move File | SOURCE: $source_file | DESTINATION: $destination | STATUS: SUCCESS"
    else
        error "Failed to move file."
    fi

    pause
}

rename_file() {

    show_header

    read -rp "Enter current file name: " old_name
    read -rp "Enter new file name: " new_name

    if [[ ! -f "$old_name" ]]
    then
        error "File does not exist."
        pause
        return
    fi

    mv "$old_name" "$new_name"

    if [[ $? -eq 0 ]]
    then
        success "File renamed successfully."
        log_activity "MODULE: File Management | ACTION: Rename File | OLD: $old_name | NEW: $new_name | STATUS: SUCCESS"
    else
        error "Failed to rename file."
    fi

    pause
}

create_directory() {

    show_header

    read -rp "Enter directory path: " dirname

    if [[ -z "$dirname" ]]
    then
        error "Directory name cannot be empty."
        pause
        return
    fi

    if [[ -d "$dirname" ]]
    then
        error "Directory already exists."
        pause
        return
    fi

    mkdir -p "$dirname"

    if [[ $? -eq 0 ]]
    then
        success "Directory created successfully."
        log_activity "MODULE: File Management | ACTION: Create Directory | DIRECTORY: $dirname | STATUS: SUCCESS"
    else
        error "Failed to create directory."
    fi

    pause
}

delete_directory() {

    show_header

    read -rp "Enter directory path: " dirname

    if [[ -z "$dirname" ]]
    then
        error "Directory name cannot be empty."
        pause
        return
    fi

    if [[ ! -d "$dirname" ]]
    then
        error "Directory does not exist."
        pause
        return
    fi

    if ! confirm_action "Delete directory '$dirname'?"
    then
        echo "Operation cancelled."
        pause
        return
    fi

    rmdir "$dirname"

    if [[ $? -eq 0 ]]
    then
        success "Directory deleted successfully."
        log_activity "MODULE: File Management | ACTION: Delete Directory | DIRECTORY: $dirname | STATUS: SUCCESS"
    else
        error "Directory is not empty or cannot be deleted."
    fi

    pause
}

search_file() {

    show_header

    read -rp "Enter directory to search: " directory
    read -rp "Enter file name: " filename

    if [[ ! -d "$directory" ]]
    then
        error "Directory does not exist."
        pause
        return
    fi

    result=$(find "$directory" -name "$filename" 2>/dev/null)

    if [[ -n "$result" ]]
    then
        echo
        echo "File Found:"
        echo "$result"

        log_activity "MODULE: File Management | ACTION: Search File | FILE: $filename | STATUS: FOUND"
    else
        error "File not found."
        log_activity "MODULE: File Management | ACTION: Search File | FILE: $filename | STATUS: NOT FOUND"
    fi

    pause
}

change_permission() {

    show_header

    read -rp "Enter file/directory path: " path
    read -rp "Enter permission (Example: 755): " permission

    if [[ ! -e "$path" ]]
    then
        error "File or directory does not exist."
        pause
        return
    fi

    chmod "$permission" "$path"

    if [[ $? -eq 0 ]]
    then
        success "Permissions changed successfully."
        log_activity "MODULE: File Management | ACTION: Change Permission | PATH: $path | PERMISSION: $permission | STATUS: SUCCESS"
    else
        error "Failed to change permissions."
    fi

    pause
}

change_owner() {

    show_header

    read -rp "Enter file/directory path: " path
    read -rp "Enter new owner: " owner

    if [[ ! -e "$path" ]]
    then
        error "File or directory does not exist."
        pause
        return
    fi

    chown "$owner" "$path"

    if [[ $? -eq 0 ]]
    then
        success "Ownership changed successfully."
        log_activity "MODULE: File Management | ACTION: Change Owner | PATH: $path | OWNER: $owner | STATUS: SUCCESS"
    else
        error "Failed to change ownership."
    fi

    pause
}
