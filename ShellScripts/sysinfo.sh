#!/usr/bin/env bash
# Author: Inesh Tandon
# Roll No: 2601660052
# Description: Prints a formatted system information report (Q2A - CSE103 Capstone)

echo "============================================================"
echo "SYSTEM INFORMATION REPORT"
echo "Name: Inesh Tandon | Roll No: 2601660052 | Date: $(date)"
echo "============================================================"
echo ""

echo "[CPU INFORMATION]"
CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(nproc)
echo "CPU Model : ${CPU_MODEL:-Unknown}"
echo "CPU Cores : ${CPU_CORES}"
echo ""

echo "[MEMORY USAGE]"
free -h | awk 'NR==2 {printf "Total RAM : %s | Used RAM : %s | Available : %s\n", $2, $3, $7}'
echo ""

echo "[TOP 3 PROCESSES BY CPU USAGE]"
ps aux --sort=-%cpu | head -n 4
echo ""

echo "============================================================"
echo "Report generated successfully."
echo "============================================================"
