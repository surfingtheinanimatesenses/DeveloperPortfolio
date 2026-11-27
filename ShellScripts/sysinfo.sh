#!/usr/bin/env bash
# Author: Archit Shukla (Roll No: 2601010043)
# Description: Generates a formatted system information report.

set -euo pipefail

STUDENT_NAME="Archit Shukla"
ROLL_NO="2601010043"
CURRENT_DATE="$(date '+%Y-%m-%d %H:%M:%S %Z')"

CPU_MODEL="$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
CPU_CORES="$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"

MEM_INFO="$(free -h | awk '/^Mem:/ {printf "Total: %s | Used: %s | Available: %s", $2, $3, $7}')"

echo "============================================================"
echo "System Report | Name: ${STUDENT_NAME} | Roll No: ${ROLL_NO} | Date: ${CURRENT_DATE}"
echo "============================================================"
echo ""
echo "[CPU Information]"
echo "  Model : ${CPU_MODEL}"
echo "  Cores : ${CPU_CORES} logical CPUs"
echo ""
echo "[Memory Usage]"
echo "  ${MEM_INFO}"
echo ""
echo "[Top 3 Processes by CPU Usage]"
printf "  %-10s %-7s %-6s %-6s %s\n" "USER" "PID" "%CPU" "%MEM" "COMMAND"
ps -eo user,pid,%cpu,%mem,comm --no-headers | sort -k3 -nr | head -n 3 | awk '{printf "  %-10s %-7s %-6s %-6s %s\n", $1, $2, $3, $4, $5}'
echo ""
echo "============================================================"
echo "Report generated successfully."
echo "============================================================"
