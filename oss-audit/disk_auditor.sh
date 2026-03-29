#!/usr/bin/env bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author  : Parth Pandey
# Purpose : Review important Linux directories and inspect the
#           VLC configuration footprint in the current account.
# ============================================================

set -u

DIRECTORIES=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib")
VLC_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/vlc"

get_owner() {
    stat -c '%U' "$1" 2>/dev/null || printf 'Unknown'
}

get_perms() {
    stat -c '%A' "$1" 2>/dev/null || printf 'Unknown'
}

get_size() {
    du -sh "$1" 2>/dev/null | awk '{print $1}'
}

printf '===============================================================\n'
printf '  Disk and Permission Audit Report\n'
printf '===============================================================\n'
printf '%-18s %-10s %-15s %s\n' "Directory" "Size" "Owner" "Permissions"
printf '%-18s %-10s %-15s %s\n' "---------" "----" "-----" "-----------"

for dir in "${DIRECTORIES[@]}"; do
    if [[ -d "$dir" ]]; then
        printf '%-18s %-10s %-15s %s\n' \
            "$dir" \
            "$(get_size "$dir")" \
            "$(get_owner "$dir")" \
            "$(get_perms "$dir")"
    else
        printf '%-18s %-10s %-15s %s\n' "$dir" "N/A" "N/A" "Missing"
    fi
done

printf '\nVLC Configuration Check\n'
printf '%s\n' '-----------------------'
if [[ -d "$VLC_DIR" ]]; then
    printf 'Path        : %s\n' "$VLC_DIR"
    printf 'Size        : %s\n' "$(get_size "$VLC_DIR")"
    printf 'Owner       : %s\n' "$(get_owner "$VLC_DIR")"
    printf 'Permissions : %s\n' "$(get_perms "$VLC_DIR")"
else
    printf 'Path        : %s\n' "$VLC_DIR"
    printf '%s\n' 'Status      : VLC configuration directory not found for this user.'
fi

printf '===============================================================\n'
