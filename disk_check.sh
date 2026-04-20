 #!/bin/bash

THRESHOLD=10

df -h | tail -n +2 | awk '{print $5, $6}' | while read usage mount; do
	percent=$(echo $usage | tr -d '%')
  if [ "$percent" -gt "$THRESHOLD" ]; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') WARNING: $mount is at ${usage} (threshold: ${THRESHOLD}%)"
  fi

done
