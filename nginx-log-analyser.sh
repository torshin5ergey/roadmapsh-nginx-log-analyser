#!/bin/bash
set -e

LOG_FILE="${1:-/var/log/nginx/access.log}"

# check file
if [[ ! -f "$LOG_FILE" ]]; then
    echo "'$LOG_FILE' not found" >&2
    exit 1
fi

echo "Analysing "$LOG_FILE""

# Top 5 IP addresses with the most requests
echo "====== Top 5 IP addresses with the most requests: ======"
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -5 | awk '{print $2 " - " $1 " requests"}'

# Top 5 most requested paths
echo "====== Top 5 most requested paths: ======"
awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -5 | awk '{print $2 " - " $1 " requests"}'

# Top 5 response status codes
echo "====== Top 5 response status codes: ======"
awk '{print $9}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -5 | awk '{print $2 " - " $1 " requests"}'

# Top 5 user agents
echo "====== Top 5 user agents: ======"
awk -F '"' '{print $6}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -5 | awk '{count=$1; $1=""; print substr($0,2) " - " count " requests"}'
