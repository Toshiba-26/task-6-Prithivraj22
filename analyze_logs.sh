#!/bin/bash

LOG_DIR=/home/prithiv/task6/access_logs.txt

declare -A jobs

[ ! -f "$LOG_DIR" ] && echo "No file found !" && exit 1

while IFS= read -r LINE; do
read -r IP ACTION USER TIMESTAMP <<<"$LINE"

if [ "$ACTION" == "job-apply" ] && [ -n "$IP" ]; then
    jobs["$IP"]=$((jobs["$IP"]+1))
fi

done < "$LOG_DIR"

echo "Associative array Created !"

echo -e "\n Lets the see the ip that uses job-apply more than 5 times"

for ipaddr in "${!jobs[@]}";do
    COUNT="${jobs[$ipaddr]}"
    
    if [ "$COUNT" -gt 5 ]; then
        echo "IP : '$ipaddr' | COUNT : '$COUNT'"
    fi
done
