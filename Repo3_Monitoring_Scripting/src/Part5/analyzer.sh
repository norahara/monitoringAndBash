#!/bin/bash

analyze_directory() {
  dir="$1"
  start=$(date +%s.%N)

  echo "Total number of folders (including all nested ones) = $(find "$dir" -type d | wc -l)"

  echo
  echo "TOP 5 folders of maximum size arranged in descending order:"
  du -h "$dir" 2>/dev/null | sort -hr | head -n 5 | nl -w1 -s" - "

  echo
  echo "Total number of files = $(find "$dir" -type f | wc -l)"

  echo
  echo "Number of:"
  echo "Configuration files (.conf) = $(find "$dir" -type f -name "*.conf" | wc -l)"
  echo "Text files = $(find "$dir" -type f -exec file {} + 2>/dev/null | grep -i 'text' | wc -l)"
  echo "Executable files = $(find "$dir" -type f -executable | wc -l)"
  echo "Log files (.log) = $(find "$dir" -type f -name "*.log" | wc -l)"
  echo "Archive files = $(find "$dir" -type f \( -iname "*.zip" -o -iname "*.tar" -o -iname "*.gz" -o -iname "*.xz" -o -iname "*.bz2" \) | wc -l)"
  echo "Symbolic links = $(find "$dir" -type l | wc -l)"

  echo
  echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"
  find "$dir" -type f -exec du -b {} + 2>/dev/null | sort -rn | head -n 10 | while read size file; do
    type=$(file -b "$file")
    echo "$(realpath "$file"), $((size/1024/1024)) MB, $type"
  done

  echo
  echo "TOP 10 executable files of maximum size arranged in descending order (path, size and MD5 hash):"
  find "$dir" -type f -executable -exec du -b {} + 2>/dev/null | sort -rn | head -n 10 | while read size file; do
    hash=$(md5sum "$file" | awk '{print $1}')
    echo "$(realpath "$file"), $((size/1024/1024)) MB, $hash"
  done

  end=$(date +%s.%N)
  duration=$(echo "$end - $start" | bc)
  echo
  echo "Script execution time (in seconds) = $duration"
}
