#!/bin/bash

package_management() {

while true
do

    show_header

    echo "========== Package Management =========="
    echo
    echo "1. Update Package List"
    echo "2. Upgrade Packages"
    echo "3. Install Package"
    echo "4. Remove Package"
    echo "5. Search Package"
    echo "6. List Installed Packages"
    echo "7. Back"
    echo

    read -rp "Select Option: " choice

    case $choice in

        1) update_packages ;;
        2) upgrade_packages ;;
        3) install_package ;;
        4) remove_package ;;
        5) search_package ;;
        6) list_packages ;;
        7) break ;;

        *)
            error "Invalid Option"
            pause
            ;;
    esac

done

}

update_packages() {

    show_header

    if $PACKAGE_MANAGER check-update
    then
        success "Package list updated successfully."

        log_activity "MODULE: Package | ACTION: Update Packages | STATUS: SUCCESS"
    else
        error "Package update failed."
    fi

    pause

}


upgrade_packages() {

    show_header

    if confirm_action "Upgrade all installed packages?"
    then

        if $PACKAGE_MANAGER upgrade -y
        then
            success "Packages upgraded successfully."

            log_activity "MODULE: Package | ACTION: Upgrade Packages | STATUS: SUCCESS"
        else
            error "Package upgrade failed."
        fi

    fi

    pause

}

install_package() {

    show_header

    read -rp "Enter package name: " package

    if $PACKAGE_MANAGER install -y "$package"
    then
        success "Package installed successfully."

        log_activity "MODULE: Package | ACTION: Install | PACKAGE: $package | STATUS: SUCCESS"
    else
        error "Package installation failed."
    fi

    pause

}

remove_package() {

    show_header

    read -rp "Enter package name: " package

    if ! confirm_action "Remove package '$package'?"
    then
        echo "Operation cancelled."
        pause
        return
    fi

    if $PACKAGE_MANAGER remove -y "$package"
    then
        success "Package removed successfully."

        log_activity "MODULE: Package | ACTION: Remove | PACKAGE: $package | STATUS: SUCCESS"
    else
        error "Failed to remove package."
    fi

    pause

}

search_package() {

    show_header

    read -rp "Enter package name: " package

    $PACKAGE_MANAGER search "$package"

    log_activity "MODULE: Package | ACTION: Search | PACKAGE: $package"

    pause

}

list_packages() {

    show_header

    rpm -qa | sort

    log_activity "MODULE: Package | ACTION: List Installed Packages"

    pause

}
