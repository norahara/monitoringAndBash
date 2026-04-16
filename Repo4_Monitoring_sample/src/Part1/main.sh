#!/bin/bash


if [ "$#" -ne 6 ]; then
  echo "Usage: $0 <path> <num_folders> <folder_chars> <num_files> <file_chars.ext> <file_size_kb>"
  exit 1
fi


TARGET_PATH="$1"          # Qayerga yaratamiz
NUM_FOLDERS="$2"          # Nechta katalog
FOLDER_CHARS="$3"         # Katalog nomi harflari (masalan: az)
NUM_FILES="$4"            # Har bir katalogga nechta fayl
FILE_CHARS_EXT="$5"       # Fayl nomi va kengaytmasi harflari (masalan: az.az)
FILE_SIZE_KB="$6"         # Fayl hajmi (masalan: 3kb)


FILE_CHARS="${FILE_CHARS_EXT%%.*}"  
EXT="${FILE_CHARS_EXT##*.}"         


mkdir -p "$TARGET_PATH/logs"
LOG_FILE="$TARGET_PATH/logs/log_$(date +%d%m%y_%H%M).log"


TODAY=$(date +%d%m%y)


check_disk_space() {
  local free_space_kb=$(df / | awk 'NR==2 {print $4}')
  if [ "$free_space_kb" -le 1048576 ]; then  
    echo "Low disk space. Exiting." >> "$LOG_FILE"
    exit 0
  fi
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


for ((i=1; i<=NUM_FOLDERS; i++)); do
  check_disk_space

  folder_name=$(generate_name "$FOLDER_CHARS" 4)
  folder_path="$TARGET_PATH/$folder_name"
  mkdir -p "$folder_path"
  echo "Created folder: $folder_path" >> "$LOG_FILE"

  for ((j=1; j<=NUM_FILES; j++)); do
    check_disk_space

    file_name=$(generate_name "$FILE_CHARS" 4)
    full_file="$folder_path/$file_name.$EXT"

   
    head -c $((FILE_SIZE_KB * 1024)) </dev/urandom > "$full_file"
    echo "Created file: $full_file $(date) Size: ${FILE_SIZE_KB}KB" >> "$LOG_FILE"
  done
done
