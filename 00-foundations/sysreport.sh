#!/usr/bin/env bash
# sysreport.sh: quick health check of a Linux server.
# Usage: ./sysreport.sh [disk_threshold_percent]   (default set to  80)
# Exit codes: 0 = OK, 1 = disk above threshold, 2 = bad argument
set -euo pipefail

THRESHOLD="${1:-80}"

if ! [[ "$THRESHOLD" =~ ^[0-9]+$ ]] || (( THRESHOLD < 1 || THRESHOLD > 99 )); then
  echo "ERROR: threshold must be a number between 1 and 99 (got '${THRESHOLD}')" >&2
  exit 2
fi

section() {
  echo
  echo "=== $1 ==="
}

echo "System report for $(hostname), $(date '+%Y-%m-%d %H:%M')"
echo "Disk threshold: ${THRESHOLD}%"

section "UPTIME"
echo "The machine's uptime is: $(uptime -p)"

section "CPU"
echo "Number of cores: $(nproc)"
echo "Load average (1, 5, 15 min): $(cut -d' ' -f1-3 /proc/loadavg)"

section "MEMORY"
USED_MEMORY_PERCENTAGE="$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')"
read -r TOTAL_MEMORY TOTAL_USED TOTAL_AVAILABLE < <(free -h | awk '/Mem:/ {print $2, $3, $7}')
echo "Total memory: ${TOTAL_MEMORY}, usage: ${USED_MEMORY_PERCENTAGE}%"
echo "Available memory: ${TOTAL_AVAILABLE}, used memory: ${TOTAL_USED}"

section "DISK"
DISK="$(df --output=pcent / | tail -n 1 | tr -dc '0-9')"
df -h /
echo "Disk usage of /: ${DISK}%"

section "TOP 5 PROCESSES BY CPU"
ps -eo pid,user,comm,%cpu,%mem --sort=-%cpu | awk 'NR <= 6'

section "LISTENING PORTS"
ss -tuln

section "RESULT"
if (( DISK > THRESHOLD )); then
  echo "WARNING: disk usage ${DISK}% is above the ${THRESHOLD}% threshold" >&2
  exit 1
fi

echo "OK: disk usage ${DISK}% is below the ${THRESHOLD}% threshold"
exit 0
