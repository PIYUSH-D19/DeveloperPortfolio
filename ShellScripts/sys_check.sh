#!/usr/bin/env bash
set -euo pipefail

echo "==============================="
echo "System Snapshot: $(date)"
echo "User: $(whoami) | Host: $(hostname)"
echo "==============================="

echo ""
echo "[Disk Usage]"
df -h

echo ""
echo "[Running Processes - Top 6]"
ps -ef | head -n 6
