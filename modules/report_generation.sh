#!/bin/bash

report_generation() {

while true
do
    show_header

    echo "========== Report Generation =========="
    echo
    echo "1. Generate Administration Report"
    echo "2. View Reports"
    echo "3. Delete Reports"
    echo "4. Back"
    echo

    read -rp "Select Option: " choice

    case $choice in
        1) generate_report ;;
        2) view_reports ;;
        3) delete_reports ;;
        4) break ;;
        *)
            error "Invalid Option"
            pause
            ;;
    esac

done

}

generate_report() {

    show_header

    report_file="$REPORT_DIR/admin_report_$(date +%Y%m%d_%H%M%S).txt"

    {
        echo "=============================================="
        echo " Linux Administration Automation Suite Report"
        echo "=============================================="
        echo
        echo "Generated On : $(date)"
        echo "Hostname     : $(hostname)"
        echo
        echo "--------------- System Summary ---------------"
        echo "Uptime:"
        uptime
        echo
        echo "Memory Usage:"
        free -h
        echo
        echo "Disk Usage:"
        df -h /
        echo
        echo "Active Users:"
        who
        echo
        echo "Running Services:"
        systemctl list-units --type=service --state=running --no-pager
        echo
        echo "--------------- Activity Log -----------------"
        cat "$LOG_FILE"
        echo
        echo "=============================================="
    } > "$report_file"

    success "Report generated successfully."

    echo
    echo "Saved as:"
    echo "$report_file"

    log_activity "MODULE: Report | ACTION: Generate Report | FILE: $report_file"

    pause

}

view_reports() {

    show_header

    if [[ -z "$(ls -A "$REPORT_DIR")" ]]
    then
        echo "No reports available."
    else
        ls -lh "$REPORT_DIR"
    fi

    pause

}

delete_reports() {

    show_header

    if ! confirm_action "Delete ALL reports?"
    then
        return
    fi

    rm -f "$REPORT_DIR"/*

    success "Reports deleted successfully."

    log_activity "MODULE: Report | ACTION: Delete Reports"

    pause

}


