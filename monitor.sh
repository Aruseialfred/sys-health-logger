#!/usr/bin/env bash
set -euo pipefail

LOG_FILE="logs/health.log"
mkdir -p logs

{
  echo "=== Health Check: $(date '+%Y-%m-%d %H:%M:%S') ==="
  echo "Disk Usage:"
  df -h / | awk 'NR==1 || NR==2'
  echo "Memory Usage:"
  free -h | awk 'NR==1 || NR==2'
  echo ""
} >> "$LOG_FILE"

echo "Snapshot appended to $LOG_FILE"
