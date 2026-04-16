#!/bin/bash

# Script: Generate 5 nginx log files in Combined Log Format
# Usage: ./main.sh
# No parameters required

# Source helper functions
DIR=$(dirname "$0")
source "$DIR/helpers/log_utils.sh"

# Directory for generated logs
o=$(pwd)/logs
mkdir -p "$o"

# Base date: today minus 4 days
base_date=$(date -d "-4 days" +"%Y-%m-%d")

# Loop to create 5 log files, one per day
for i in {0..4}; do
  log_date=$(date -d "$base_date +$i days" +"%d/%b/%Y")
  filename="$o/access_${log_date//\//-}.log"
  num_entries=$(( RANDOM % 901 + 100 ))  # 100–1000 entries

  # Starting timestamp (00:00:00)
  start_ts=$(date -d "${base_date} +$i days" +%s)
  interval=$(( 86400 / num_entries ))

  echo "Generating $num_entries entries for $filename"

  for ((j=0; j<num_entries; j++)); do
 
    ts=$(date -d "@$((start_ts + j * interval))" +"%d/%b/%Y:%H:%M:%S +0000")
    ip=$(rand_ip)
    method=$(rand_method)
    url=$(rand_url)
    code=$(rand_code)
    size=$(( RANDOM % 5000 + 200 ))  
    agent=$(rand_agent)

    echo "$ip - - [$ts] \"$method $url HTTP/1.1\" $code $size \"-\" \"$agent\"" >> "$filename"
  done

 
  cat << 'EOF' >> "$filename"
# Response codes used:
# 200 OK – successful HTTP request
# 201 Created – resource created successfully
# 400 Bad Request – malformed syntax
# 401 Unauthorized – authentication required
# 403 Forbidden – server refuses to fulfill
# 404 Not Found – resource not found
# 500 Internal Server Error – generic server error
# 501 Not Implemented – server does not support
# 502 Bad Gateway – invalid response from upstream
# 503 Service Unavailable – temporary overload
EOF

done
