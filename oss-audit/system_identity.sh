#!/usr/bin/env bash
# ============================================================
# Script 1: System Identity Report
# Author  : Parth Pandey
# Software: VLC Media Player
# Purpose : Summarise the host Linux environment that supports
#           the open-source software audit.
# ============================================================

set -u

STUDENT_NAME="Parth Pandey"
SOFTWARE_CHOICE="VLC Media Player"
OS_LICENSE="GNU General Public License family (Linux distributions vary by component)"

get_distro() {
    if [[ -r /etc/os-release ]]; then
        awk -F= '/^PRETTY_NAME=/{gsub(/"/, "", $2); print $2}' /etc/os-release
    else
        printf 'Unavailable'
    fi
}

get_uptime() {
    if command -v uptime >/dev/null 2>&1; then
        uptime -p 2>/dev/null || uptime
    else
        printf 'Unavailable'
    fi
}

printf '========================================\n'
printf '  Open Source Audit: %s\n' "$STUDENT_NAME"
printf '  Chosen Software  : %s\n' "$SOFTWARE_CHOICE"
printf '========================================\n'
printf '%-13s: %s\n' "Hostname" "$(hostname 2>/dev/null || printf 'Unavailable')"
printf '%-13s: %s\n' "Distribution" "$(get_distro)"
printf '%-13s: %s\n' "Kernel" "$(uname -sr)"
printf '%-13s: %s\n' "Architecture" "$(uname -m)"
printf '%-13s: %s\n' "User" "$(whoami)"
printf '%-13s: %s\n' "Home" "${HOME:-Unavailable}"
printf '%-13s: %s\n' "Shell" "${SHELL:-Unavailable}"
printf '%-13s: %s\n' "Uptime" "$(get_uptime)"
printf '%-13s: %s\n' "Date/Time" "$(date '+%A, %d %B %Y %H:%M:%S %Z')"
printf '%-13s: %s\n' "OS License" "$OS_LICENSE"
printf '========================================\n'
