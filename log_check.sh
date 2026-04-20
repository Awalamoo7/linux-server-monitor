#!/bin/bash

LOGFILES="/var/log/nginx/error.log /var/log/syslog"

for log in $LOGFILES; do
  if [ -f "$log" ]; then
    count=$(sudo grep -ic "error" "$log")
    echo "$(date '+%Y-%m-%d %H:%M:%S') $log: $count error(s) found"
    if [ "$count" -gt 0 ]; then
      echo "--- Most recent errors ---"
      sudo grep -i "error" "$log" | tail -5
      echo ""
    fi
  else
    echo "$(date '+%Y-%m-%d %H:%M:%S') WARNING: $log not found"
  fi
done
