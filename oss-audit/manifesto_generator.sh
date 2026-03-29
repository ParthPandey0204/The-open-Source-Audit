#!/usr/bin/env bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author  : Parth Pandey
# Purpose : Collect a short personal reflection on open-source
#           values and save it as a timestamped text file.
# ============================================================

set -u

printf '========================================\n'
printf '  Open Source Manifesto Generator\n'
printf '========================================\n'

read -r -p '1. Tool you rely on: ' TOOL
read -r -p '2. What freedom means to you: ' FREEDOM
read -r -p '3. What you want to build and share: ' BUILD

DATE="$(date '+%d %B %Y')"
TIMESTAMP="$(date '+%Y%m%d_%H%M%S')"
AUTHOR="$(whoami)"
OUTPUT="manifesto_${AUTHOR}_${TIMESTAMP}.txt"

{
    printf 'Open Source Manifesto\n'
    printf 'Generated : %s\n' "$DATE"
    printf 'Author    : %s\n' "$AUTHOR"
    printf '\n'
    printf 'I rely on %s because open-source tools make learning and participation more accessible.\n' "$TOOL"
    printf 'To me, freedom means %s.\n' "$FREEDOM"
    printf 'I want to build %s and release it in a way that others can study, improve, and share.\n' "$BUILD"
} > "$OUTPUT"

printf 'Saved to %s\n' "$OUTPUT"
printf '\n'
cat "$OUTPUT"
