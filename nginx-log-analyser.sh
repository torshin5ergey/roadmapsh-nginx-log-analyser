#!/bin/bash
set -e

# Top 5 IP addresses with the most requests
echo "Top 5 IP addresses with the most requests:"
awk '{print $1}' nginx-access.log | sort | uniq -c | sort -nr | head -5 | awk '{print $2 " - " $1 " requests"}'

# Top 5 most requested paths
echo
echo "Top 5 most requested paths:"
awk '{print $7}' nginx-access.log | sort | uniq -c | sort -nr | head -5 | awk '{print $2 " - " $1 " requests"}'

# Top 5 response status codes
echo
echo "Top 5 response status codes:"
awk '{print $9}' nginx-access.log | sort | uniq -c | sort -nr | head -5 | awk '{print $2 " - " $1 " requests"}'

# Top 5 user agents
echo
echo "Top 5 user agents:"

