 #!/bin/bash
 
 THRESHOLD=800

 available_mem=$(free -m | sed -n '2p' | awk '{print $7}') 

 if [ "$available_mem" -lt "$THRESHOLD" ]; then
	 echo "$(date '+%Y-%m-%d %H:%M:%S') WARNING: Memory $available_mem is below (threshold:${THRESHOLD}MB)"
 fi
