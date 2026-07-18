# Linux Administration Automation Suite

## Description

The **Linux Administration Automation Suite** is a modular, interactive shell-based Text User Interface (TUI) designed for system administrators to automate daily tasks on RHEL-based (Red Hat Enterprise Linux) and Debian-based Linux environments. It incorporates 11 operational modules managed by a centralized dashboard controller.

Central configuration allows administrators to toggle pathways, date formats, and target package managers (`dnf`/`apt`) depending on the environment.

---

## Suite Architecture

```
Linux-Admin-Suite/
├── main.sh                 # Dashboard controller and entry point
├── config/
│   └── config.conf         # Central configurations (variables, paths, formats)
├── logs/
│   └── activity.log        # Unified activity log recording all user actions
├── backups/                # Storage directory for tarball archives (.tar.gz)
├── reports/                # Output directory for generated system summaries
├── restore/                # Destination directory for backup restorations
└── modules/                # 11 operational modules sourced by main.sh
    ├── common.sh           # Sourced utility module (checks root, initializes, logs)
    ├── user_management.sh  # User account operations (add, delete, lock, shell etc.)
    ├── file_management.sh  # File system operations (creation, permissions, ownership)
    ├── backup_restore.sh   # Compression, directory backup, and restoration
    ├── service_monitor.sh  # systemd service operations (start, stop, enable etc.)
    ├── process_management.sh # Process diagnostics, signals, priorities
    ├── package_management.sh # Package installs, lists, upgrades via DNF/YUM/APT
    ├── network_diagnostics.sh # Core diagnostics (ping, listening ports, interfaces)
    ├── disk_usage.sh       # Storage search, directory sizing, large file locator
    ├── system_health.sh    # Overall CPU, memory, uptime, network connection health
    ├── log_analysis.sh     # Activity log auditing (search, tail, clear)
    └── report_generation.sh # Detailed text report generator including logs
```

---

## Prerequisites

- Linux system (RHEL/Rocky/Fedora or Debian/Ubuntu/Kali)
- Bash shell
- Root or `sudo` privileges (required to add users, install packages, check services, etc.)

---

## How to Execute

1. Make the controller script executable:
   ```bash
   chmod +x main.sh
   ```

2. Run the suite as root:
   ```bash
   sudo ./main.sh
   ```

---

## Configuration (`config/config.conf`)

Adjust the values in the config file to change the suite's global behavior:

```bash
# Unified log file
LOG_FILE="logs/activity.log"

# Report destination folder
REPORT_DIR="reports"

# Backup destination folder
BACKUP_DIR="backups"

# Restoration destination folder
RESTORE_DIR="restore"

# Default backup directory
DEFAULT_BACKUP="/home"

# Package manager choice ("dnf" for RHEL/Fedora, "apt" for Debian/Ubuntu)
PACKAGE_MANAGER="dnf"

# Log date format
DATE_FORMAT="+%Y-%m-%d %H:%M:%S"
```

---

## Features & Modules

### 1. User Management
Allows creating users, deleting users, viewing all system accounts, searching for specific accounts, and modifying user properties (such as changing home directories, default shells, primary groups, adding to supplementary groups, setting passwords, and locking/unlocking accounts).

### 2. File & Directory Management
Supports basic file system commands, recursive file searching, change of permission flags (`chmod`), and ownership adjustments (`chown`).

### 3. Backup & Restore
Automates compressing folders into `.tar.gz` archives with dynamic timestamps, verifying existing backups, and extraction of archives to target locations.

### 4. Service Monitoring
Provides access to query status, start, stop, restart, enable, or disable system utilities via systemd.

### 5. Process Management
Provides a TUI diagnostics screen to inspect active processes, send signals (`kill` via PID), modify execution priority levels (`renice`), and list the top 10 CPU/Memory consumption items.

### 6. Package Management
Interfaces with `$PACKAGE_MANAGER` (configured as DNF or APT) to download/install packages, remove programs, check updates, search libraries, and list installed applications.

### 7. Network Diagnostics
Retrieves details on interfaces, displays listening ports (`ss -tuln`), queries the routing table, executes standard domain lookups (`getent`), and checks connectivity.

### 8. Disk Usage Analysis
Performs queries to list size distributions, locates the top 10 largest directories, and runs queries to find files exceeding specific sizes (e.g., `+100M`).

### 9. System Health Check
Compiles an instantaneous snapshot of system load averages, memory margins, disk layouts, active users, and system uptime.

### 10. Log Analysis
Allows the administrator to filter, tail the last 20 rows, or clear the unified activity log (`logs/activity.log`).

### 11. Report Generation
Aggregates all performance data and logs into a single report saved in the `reports/` folder.

---

## Activity Logging

All user choices, successful operations, and failures are recorded automatically to `$LOG_FILE` via the `log_activity` helper in `modules/common.sh`.

Example log format:
```
2026-07-11 19:40:02 | user created : testuser
2026-07-11 19:41:15 | MODULE: Backup | ACTION: Create Backup | SOURCE: /var/www | FILE: www_20260711_194115.tar.gz | STATUS: SUCCESS
```

## Note

The Linux Administration Automation Suite has been designed as a generic Bash shell application intended to be portable across most Linux distributions. The core functionality relies on standard Linux utilities and Bash scripting, making the application largely distribution-independent.

For package management, the current implementation uses the **APT** package manager because the project was developed and demonstrated on **Kali Linux**, which is based on Debian. On Linux distributions that use different package managers (such as **DNF** on Fedora, **YUM** on older Red Hat/CentOS systems, or **Pacman** on Arch Linux), only the package management module needs to be modified or configured to use the appropriate package manager. All other modules remain compatible with standard Linux systems.

The demonstration, testing, and screenshots presented in this report were performed on **Kali Linux**, but the application is designed so that it can be adapted to run on other Linux distributions with minimal configuration changes.

