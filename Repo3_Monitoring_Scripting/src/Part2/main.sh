#!/bin/bash

source ./system_info.sh

# 1. Tizim haqida ma’lumotlarni ko‘rsatish
collect_system_info


echo
read -p "Do you want to save the output to a file? (Y/N): " answer

if [[ "$answer" == "Y" || "$answer" == "y" ]]; then
  filename="$(date '+%d_%m_%y_%H_%M_%S').status"
  collect_system_info > "$filename"
  echo "Saved to $filename"
else
  echo "Data not saved."    
fi
