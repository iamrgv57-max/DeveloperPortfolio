#!/bin/bash
# Author: Raghav Kumar (Roll No: 2601630013)
# Description: Displays a formatted system information report.

CURRENT_DATE=$(date "+%Y-%m-%d %H:%M:%S %Z")
CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(nproc)

TOTAL_MEM=$(free -h | awk '/^Mem:/ {print $2}')
USED_MEM=$(free -h | awk '/^Mem:/ {print $3}')

echo "============================================================"
echo "System Report | Raghav Kumar | Roll No: 2601630013 | $CURRENT_DATE"
echo "============================================================"
echo ""
echo "CPU Information:"
echo "  Model : $CPU_MODEL"
echo "  Cores : $CPU_CORES"
echo ""
echo "Memory Usage:"
echo "  Total : $TOTAL_MEM"
echo "  Used  : $USED_MEM"
echo ""
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 4
echo ""
echo "============================================================"
echo "Report generated successfully."
