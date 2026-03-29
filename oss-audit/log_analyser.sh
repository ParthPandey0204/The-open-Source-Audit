#!/usr/bin/env bash
# ============================================================
# Script 4: Log File Analyzer
# Author  : Parth Pandey
# Purpose : Count case-insensitive keyword matches in a log file
#           and print the most recent matching lines.
# ============================================================

set -u

LOGFILE="${1:-}"
KEYWORD="${2:-error}"

if [[ -z "$LOGFILE" ]]; then
    printf 'Usage: %s <logfile> [keyword]\n' "$0" >&2
    exit 1
fi

if [[ ! -f "$LOGFILE" ]]; then
    printf 'Error: "%s" does not exist or is not a regular file.\n' "$LOGFILE" >&2
    exit 1
fi

TMP_MATCHES="$(mktemp)"
trap 'rm -f "$TMP_MATCHES"' EXIT

grep -inF "$KEYWORD" "$LOGFILE" >"$TMP_MATCHES" || true
COUNT="$(wc -l < "$TMP_MATCHES" | tr -d ' ')"

printf '=== Log File Analyzer ===\n'
printf 'File      : %s\n' "$LOGFILE"
printf 'Keyword   : %s\n' "$KEYWORD"
printf 'Matches   : %s\n' "$COUNT"
printf '\n'

if [[ "$COUNT" -gt 0 ]]; then
    printf '%s\n' '--- Last 5 matching lines ---'
    tail -n 5 "$TMP_MATCHES"
else
    printf '%s\n' 'No matches found.'
fi

printf '=== Done ===\n'
