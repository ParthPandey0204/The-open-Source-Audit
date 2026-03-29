#!/usr/bin/env bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author  : Parth Pandey
# Purpose : Check whether a package is installed, report its
#           version when possible, and connect it to a FOSS
#           philosophy statement.
# ============================================================

set -u

PACKAGE="${1:-vlc}"

print_package_info() {
    if command -v dpkg-query >/dev/null 2>&1; then
        if dpkg-query -W -f='${Status}\t${Version}\n' "$PACKAGE" 2>/dev/null | grep -q '^install ok installed'; then
            VERSION="$(dpkg-query -W -f='${Version}\n' "$PACKAGE" 2>/dev/null)"
            printf 'Status   : INSTALLED\n'
            printf 'Version  : %s\n' "${VERSION:-Unknown}"
            return 0
        fi
    elif command -v rpm >/dev/null 2>&1; then
        if rpm -q "$PACKAGE" >/dev/null 2>&1; then
            printf 'Status   : INSTALLED\n'
            printf 'Version  : %s\n' "$(rpm -q --queryformat '%{VERSION}-%{RELEASE}\n' "$PACKAGE" 2>/dev/null)"
            return 0
        fi
    elif command -v pacman >/dev/null 2>&1; then
        if pacman -Q "$PACKAGE" >/dev/null 2>&1; then
            printf 'Status   : INSTALLED\n'
            printf 'Version  : %s\n' "$(pacman -Q "$PACKAGE" 2>/dev/null | awk '{print $2}')"
            return 0
        fi
    fi

    printf 'Status   : NOT INSTALLED\n'
    return 1
}

package_philosophy() {
    case "$PACKAGE" in
        vlc)
            printf '%s\n' 'Philosophy: VLC shows how community-built software can stay universal, free to study, and free to share.'
            ;;
        firefox)
            printf '%s\n' 'Philosophy: Firefox represents user-first software built to protect an open and accessible web.'
            ;;
        git)
            printf '%s\n' 'Philosophy: Git demonstrates how collaborative tooling can outgrow closed systems through shared maintenance.'
            ;;
        python|python3)
            printf '%s\n' 'Philosophy: Python thrives because readability, openness, and community stewardship reinforce each other.'
            ;;
        *)
            printf '%s\n' 'Philosophy: Open-source software endures because communities can inspect, improve, and redistribute what they depend on.'
            ;;
    esac
}

printf '=== FOSS Package Inspector ===\n'
printf 'Package  : %s\n' "$PACKAGE"
print_package_info
package_philosophy
