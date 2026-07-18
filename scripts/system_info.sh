#!/bin/bash
# system_info.sh
# Prints a quick summary of the system: OS, CPU, memory, disk, and uptime.

echo "===== System Information ====="
echo "Hostname   : $(hostname)"
echo "OS         : $(uname -s)"
echo "Kernel     : $(uname -r)"
echo "Uptime     : $(uptime -p 2>/dev/null || uptime)"
echo

echo "===== CPU ====="
if [ -f /proc/cpuinfo ]; then
    grep "model name" /proc/cpuinfo | head -1 | sed 's/model name\s*: //'
    echo "Cores      : $(nproc)"
fi
echo

echo "===== Memory ====="
free -h 2>/dev/null || echo "free command not available"
echo

echo "===== Disk Usage ====="
df -h --total 2>/dev/null | grep -E "Filesystem|total"

echo "==============================="
