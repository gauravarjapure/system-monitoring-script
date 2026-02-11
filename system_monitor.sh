#!/bin/bash

# ================================
# System Monitoring Script
# Author: Gaurav Arjapure
# ================================

# Thresholds
DISK_THRESHOLD=02
MEM_THRESHOLD=07
LOG_FILE="logs/monitor.log"

DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "---------------------------------" >> $LOG_FILE
echo "System Check at $DATE" >> $LOG_FILE

# -------- Disk Usage --------
DISK_USAGE=$(df / | tail -1 | awk '{print $5}' | sed 's/%//g')

if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
  echo "ALERT: Disk usage is ${DISK_USAGE}% (Threshold: ${DISK_THRESHOLD}%)"
  echo "ALERT: Disk usage is ${DISK_USAGE}%" >> $LOG_FILE
else
  echo "Disk usage is normal: ${DISK_USAGE}%"
fi

# -------- Memory Usage --------
MEM_USAGE=$(free | awk '/Mem/ {printf("%.0f"), $3/$2 * 100}')

if [ "$MEM_USAGE" -ge "$MEM_THRESHOLD" ]; then
  echo "ALERT: Memory usage is ${MEM_USAGE}% (Threshold: ${MEM_THRESHOLD}%)"
  echo "ALERT: Memory usage is ${MEM_USAGE}%" >> $LOG_FILE
else
  echo "Memory usage is normal: ${MEM_USAGE}%"
fi

# -------- Top Processes --------
echo ""
echo "Top 5 CPU Consuming Processes:"
ps -eo pid,ppid,cmd,%cpu,%mem --sort=-%cpu | head -6

echo ""
echo "Top 5 Memory Consuming Processes:"
ps -eo pid,ppid,cmd,%cpu,%mem --sort=-%mem | head -6

echo "Check completed."

