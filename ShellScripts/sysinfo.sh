#!/usr/bin/env bash
# Author: Piyush Das

set -euo pipefail

NAME="Piyush Das"
ROLL_NO="2601010048"

echo "=========================================="
echo "Name: $NAME | Roll No: $ROLL_NO | Date: $(date)"
echo "=========================================="

CPU_MODEL=$(lscpu 2>/dev/null | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' || true)
CPU_CORES=$(nproc 2>/dev/null || echo "N/A")
echo "CPU: ${CPU_MODEL:-$(uname -m)} | Cores: $CPU_CORES"

if command -v free >/dev/null 2>&1; then
  free -h | awk '/Mem:/ {print "Memory: Total=" $2 ", Used=" $3 ", Free=" $4}'
fi

echo ""
echo "Top 3 Processes by CPU:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu 2>/dev/null | head -n 4 || ps aux | head -n 4

echo ""
echo "Report generated successfully."
