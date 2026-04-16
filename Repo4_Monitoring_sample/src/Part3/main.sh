#!/bin/bash

set -e

# === MODE TEKSHIRISH ===
if [[ "$#" -ne 1 ]]; then
  echo "Usage: $0 <mode: 1-log, 2-datetime, 3-pattern>"
  exit 1
fi

MODE="$1"
LOG_DIR="../Part2/logs"  
LATEST_LOG=$(ls -t "$LOG_DIR"/log_*.log | head -n1)


delete_by_log() {
  echo " Deleting files and folders from log: $LATEST_LOG"
  while IFS= read -r line; do
    if [[ "$line" == Created* ]]; then
      path=$(echo "$line" | awk '{print $3}')
      if [ -f "$path" ]; then
        rm -f "$path" && echo "Deleted file: $path"
      elif [ -d "$path" ]; then
        rm -rf "$path" && echo "Deleted folder: $path"
      fi
    fi
  done < "$LATEST_LOG"
}

delete_by_time() {
  echo "Enter start time (format: YYYY-MM-DD HH:MM):"
  read start_time
  echo " Enter end time (format: YYYY-MM-DD HH:MM):"
  read end_time

  start_ts=$(date -d "$start_time" +%s)
  end_ts=$(date -d "$end_time" +%s)

  echo "🧹 Deleting files created between $start_time and $end_time..."

  find / -type f -newermt "$start_time" ! -newermt "$end_time" 2>/dev/null -exec rm -v {} \;
  find / -type d -newermt "$start_time" ! -newermt "$end_time" 2>/dev/null -exec rm -rv {} \;
}


delete_by_pattern() {
  echo " Enter name pattern to match (e.g. azazaz_110725):"
  read pattern

  echo "Searching for files and folders with pattern: $pattern"
  find / -name "*$pattern*" 2>/dev/null | while read path; do
    if [ -f "$path" ]; then
      rm -f "$path" && echo "Deleted file: $path"
    elif [ -d "$path" ]; then
      rm -rf "$path" && echo "Deleted folder: $path"
    fi
  done
}


case "$MODE" in
  1) delete_by_log ;;
  2) delete_by_time ;;
  3) delete_by_pattern ;;
  *)
    echo "Unknown mode: $MODE"
    exit 1
    ;;
esac
