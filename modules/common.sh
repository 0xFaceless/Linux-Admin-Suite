#!/bin/bash

#comman functions

#configuartion

source config/config.conf

# print the header

show_header(){
	clear
	echo "===================================================="
	echo "      Linux Administration Automation Suite"
	echo "===================================================="
}

#logging
log_activity(){
	local message="$1"
	echo "$(timestamp) | $message" >> "$LOG_FILE"

}

timestamp(){
	date "$DATE_FORMAT"

}


#error message
error(){
	echo 
	echo "[Error] $1"

}

# sucess message
success(){
	echo
    	echo "[SUCCESS] $1"


}
#pause
pause(){
	echo 
	read -rp "press enter to contiune......"

}
#confirmation
confirm_action() {
    read -rp "$1 (y/n): " choice

    case "$choice" in
        y|Y) return 0 ;;
        *)   return 1 ;;
    esac
}
#root permission checker
check_root() {

    if [[ $EUID -ne 0 ]]; then
        error "Run this program using sudo or as root."
        exit 1
    fi

}
validate_username() {

    [[ "$1" =~ ^[a-z_][a-z0-9_-]*$ ]]

}
validate_directory() {

    [[ -d "$1" ]]

}
validate_file() {

    [[ -f "$1" ]]

}
# create required dir and files
initialize() {

    mkdir -p backups
    mkdir -p reports
    mkdir -p restore
    mkdir -p logs

    touch "$LOG_FILE"

}
