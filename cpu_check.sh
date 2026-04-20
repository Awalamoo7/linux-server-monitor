#!/bin/bash

THRESHOLD=5

idle_cpu=$(top -bn1 | head -5 | sed -n '3p' | awk '{print $8}' | cut -d '.' -f1)

cpu_usage=$((100 - $idle_cpu))

if [ "$cpu_usage" -gt "$THRESHOLD" ]; then
	echo "WARNING: CPU Usage $cpu_usage% is greater than threshold $THRESHOLD%"
fi




