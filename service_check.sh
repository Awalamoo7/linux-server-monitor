#!/bin/bash

for service in nginx postgresql; do
  status=$(systemctl is-active $service)
  if [ "$status" != "active" ]; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') WARNING: $service is $status"
  fi
done
