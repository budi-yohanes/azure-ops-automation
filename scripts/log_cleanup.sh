#!/usr/bin/env bash
# ==============================================================================
# Linux Worker Node & Container Runtime Log Cleanup Script
# Author: Budi Yohanes Satrio W.
# ==============================================================================

set -euo pipefail

LOG_DIR="/var/log"
RETENTION_DAYS=14

echo "=========================================================================="
echo " [LINUX LOG CLEANUP] Purging logs older than ${RETENTION_DAYS} days in ${LOG_DIR}"
echo "=========================================================================="

# 1. Truncate Docker / Containerd JSON logs exceeding 100MB
echo "Checking container runtime log sizes..."
find /var/lib/docker/containers/ -name "*-json.log" -size +100M -exec truncate -s 10M {} + || true

# 2. Delete archived system log files (.gz / .1) older than retention threshold
echo "Purging old compressed syslog archives..."
find "${LOG_DIR}" -type f \( -name "*.gz" -o -name "*.1" -o -name "*.old" \) -mtime +"${RETENTION_DAYS}" -delete

# 3. Vacuum systemd journal logs to max 500M
echo "Vacuuming systemd journal logs..."
journalctl --vacuum-size=500M || true

echo "[SUCCESS] Linux log cleanup completed."
