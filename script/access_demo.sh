#!/usr/bin/env bash
set -euo pipefail

LOG="${1:-linux/text/access.log}"

if [[ ! -f "$LOG" ]]; then
    echo "error: log file not found: $LOG" >&2
    exit 1
fi

echo "== total =="
wc -l < "$LOG"

echo "== top 5 IP =="
awk '{print $1}' "$LOG" \
    | sort \
    | uniq -c \
    | sort -nr \
    | head -5

echo "== 404 paths =="
grep ' 404 ' "$LOG" \
    | awk '{print $6}' \
    | sort \
    | uniq -c \
    | sort -nr

echo "== replace 404 -> NOT_FOUND (first 3 lines) =="
sed 's/ 404 / NOT_FOUND /g' "$LOG" | head -3