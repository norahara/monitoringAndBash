#!/bin/bash

print_colored_line() {
  label="$1"
  value="$2"
  echo -e "${bg1}${fg1}${label}\033[0m = ${bg2}${fg2}${value}\033[0m"
}

print_system_info() {
  print_colored_line "HOSTNAME" "$(hostname)"
  print_colored_line "TIMEZONE" "$(timedatectl | grep "Time zone" | awk '{print $3, $4, $5}')"
  print_colored_line "USER" "$USER"
  print_colored_line "OS" "$(lsb_release -ds)"
  print_colored_line "DATE" "$(date '+%d %B %Y %H:%M:%S')"
  print_colored_line "UPTIME" "$(uptime -p)"
  print_colored_line "UPTIME_SEC" "$(awk '{print $1}' /proc/uptime)"
  print_colored_line "IP" "$(hostname -I | awk '{print $1}')"
  print_colored_line "MASK" "$(ip -o -f inet addr show | awk '/scope global/ {print $4}' | cut -d/ -f2 | head -1)"
  print_colored_line "GATEWAY" "$(ip r | grep default | awk '{print $3}')"

  ram_total=$(free -g | awk '/Mem/ {printf "%.3f", $2/1024}')
  ram_used=$(free -g | awk '/Mem/ {printf "%.3f", $3/1024}')
  ram_free=$(free -g | awk '/Mem/ {printf "%.3f", $4/1024}')
  print_colored_line "RAM_TOTAL" "$ram_total GB"
  print_colored_line "RAM_USED" "$ram_used GB"
  print_colored_line "RAM_FREE" "$ram_free GB"

  disk_data=$(df / | awk 'NR==2 {printf "%.2f %.2f %.2f", $2/1024, $3/1024, $4/1024}')
  print_colored_line "SPACE_ROOT" "$(echo $disk_data | awk '{print $1}') MB"
  print_colored_line "SPACE_ROOT_USED" "$(echo $disk_data | awk '{print $2}') MB"
  print_colored_line "SPACE_ROOT_FREE" "$(echo $disk_data | awk '{print $3}') MB"
}
