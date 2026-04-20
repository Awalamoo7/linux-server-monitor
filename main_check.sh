#!/bin/bash

LOGDIR=/home/ubuntu/monitor/logs
REPORT="$LOGDIR/report_$(date '+%Y-%m-%d_%H-%M-%S').log"

echo "=====================================" > "$REPORT"
echo "Server Health Check Report" >> "$REPORT"
echo "Host: $(hostname)" >> "$REPORT"
echo "Date: $(date '+%Y-%m-%d %H:%M:%S')" >> "$REPORT"
echo "=====================================" >> "$REPORT"
echo "" >> "$REPORT"

echo "--- Disk Usage ---" >> "$REPORT"
bash /home/ubuntu/monitor/disk_check.sh >> "$REPORT"
echo "" >> "$REPORT"

echo "--- Memory Usage ---" >> "$REPORT"
bash /home/ubuntu/monitor/mem_checker.sh >> "$REPORT"
echo "" >> "$REPORT"

echo "--- CPU Usage ---" >> "$REPORT"
bash /home/ubuntu/monitor/cpu_check.sh >> "$REPORT"
echo "" >> "$REPORT"

echo "--- Service Status ---" >> "$REPORT"
bash /home/ubuntu/monitor/service_check.sh >> "$REPORT"
echo "" >> "$REPORT"

echo "--- Log Errors ---" >> "$REPORT"
bash /home/ubuntu/monitor/log_check.sh >> "$REPORT"
echo "" >> "$REPORT"

echo "Report saved to $REPORT"
