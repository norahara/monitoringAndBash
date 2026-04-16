#!/bin/bash

set -e  
START_TIME=$(date +%s)


if [ "$#" -ne 3 ]; then
  echo "Usage: $0 <folder_chars> <file_chars.ext> <file_size_MB>"
  exit 1
fi

FOLDER_CHARS="$1"
FILE_CHARS_EXT="$2"
FILE_SIZE_MB="$3"

FILE_CHARS="${FILE_CHARS_EXT%%.*}"
EXT="${FILE_CHARS_EXT##*.}"

TODAY=$(date +%d%m%y)
LOG_DIR="./logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/log_$(date +%d%m%y_%H%M).log"

check_disk_space() {
  local free_kb=$(df / | awk 'NR==2 {print $4}')
  if [ "$free_kb" -le 1048576 ]; then
    echo "Diskda 1GB dan kam joy qoldi. Chiqyapman." | tee -a "$LOG_FILE"
    return 1
  fi
  return 0
}


generate_name() {
  local base_chars="$1"
  local min_length="$2"
  local name="${base_chars}"

  while [ "${#name}" -lt "$min_length" ]; do
    name="${name}${base_chars:RANDOM%${#base_chars}:1}"
  done

  echo "${name}_${TODAY}"
}


get_valid_dirs() {
  find / -type d 2>/dev/null | grep -Ev '(/bin|/sbin)' | shuf | head -n 100
}

for dir in $(get_valid_dirs); do
  check_disk_space || break

  folder_name=$(generate_name "$FOLDER_CHARS" 5)
  full_folder="$dir/$folder_name"

  mkdir -p "$full_folder" 2>/dev/null || continue
  echo "Created folder: $full_folder" >> "$LOG_FILE"

  num_files=$((RANDOM % 10 + 1))  # tasodifiy 1–10 ta fayl

  for ((i=1; i<=num_files; i++)); do
    check_disk_space || break

    file_name=$(generate_name "$FILE_CHARS" 5)
    full_file="$full_folder/$file_name.$EXT"

    head -c $((FILE_SIZE_MB * 1024 * 1024)) </dev/urandom > "$full_file"
    echo "Created file: $full_file $(date) Size: ${FILE_SIZE_MB}MB" >> "$LOG_FILE"
  done
done

END_TIME=$(date +%s)
DURATION=$((END_TIME - START_TIME))

echo "Started at: $(date -d @$START_TIME)" >> "$LOG_FILE"
echo "Ended at: $(date -d @$END_TIME)" >> "$LOG_FILE"
echo "Duration: ${DURATION} seconds" >> "$LOG_FILE"


echo "Done. Details written to $LOG_FILE"
