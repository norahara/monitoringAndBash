#!/bin/bash


if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <mode: 1, 2, 3, or 4>"
  exit 1
fi

MODE=$1
LOG_DIR="../Part4/logs"
FILES=$(find "$LOG_DIR" -type f -name "access_*.log")

if [[ -z "$FILES" ]]; then
  echo "No log files found in $LOG_DIR"
  exit 1
fi

case $MODE in
  1)
    echo " All entries sorted by response code:"
    awk '{print $0}' $FILES | sort -k9
    ;;

  2)
    echo "Unique IP addresses found:"
    awk '{print $1}' $FILES | sort | uniq
    ;;

  3)
    echo "All error requests (HTTP 4xx or 5xx):"
    awk '$9 ~ /^[45][0-9][0-9]$/' $FILES
    ;;

  4)
    echo "Unique IPs that caused errors (4xx/5xx):"
    awk '$9 ~ /^[45][0-9][0-9]$/ {print $1}' $FILES | sort | uniq
    ;;

  *)
    echo "Invalid mode: $MODE"
    exit 1
    ;;
esac
