#!/bin/bash

network_diagnostics() {

while true
do
    show_header

    echo "========== Network Diagnostics =========="
    echo
    echo "1. Show IP Address"
    echo "2. Ping Host"
    echo "3. Show Routing Table"
    echo "4. Show Listening Ports"
    echo "5. Network Interfaces"
    echo "6. DNS Lookup"
    echo "7. Back"
    echo

    read -rp "Select Option: " choice

    case $choice in
        1) show_ip ;;
        2) ping_host ;;
        3) routing_table ;;
        4) listening_ports ;;
        5) network_interfaces ;;
        6) dns_lookup ;;
        7) break ;;
        *)
            error "Invalid Option"
            pause
            ;;
    esac

done

}

show_ip() {

    show_header

    ip addr show

    log_activity "MODULE: Network | ACTION: Show IP Address"

    pause

}

ping_host() {

    show_header

    read -rp "Enter hostname/IP: " host

    ping -c 4 "$host"

    if [[ $? -eq 0 ]]
    then
        success "Host is reachable."

        log_activity "MODULE: Network | ACTION: Ping | HOST: $host | STATUS: SUCCESS"
    else
        error "Host is unreachable."

        log_activity "MODULE: Network | ACTION: Ping | HOST: $host | STATUS: FAILED"
    fi

    pause

}

routing_table() {

    show_header

    ip route

    log_activity "MODULE: Network | ACTION: Routing Table"

    pause

}

listening_ports() {

    show_header

    ss -tuln

    log_activity "MODULE: Network | ACTION: Listening Ports"

    pause

}

network_interfaces() {

    show_header

    ip link show

    log_activity "MODULE: Network | ACTION: Network Interfaces"

    pause

}

dns_lookup() {

    show_header

    read -rp "Enter domain name: " domain

    getent hosts "$domain"

    if [[ $? -eq 0 ]]
    then
        success "DNS lookup successful."

        log_activity "MODULE: Network | ACTION: DNS Lookup | DOMAIN: $domain | STATUS: SUCCESS"
    else
        error "DNS lookup failed."

        log_activity "MODULE: Network | ACTION: DNS Lookup | DOMAIN: $domain | STATUS: FAILED"
    fi

    pause

}

