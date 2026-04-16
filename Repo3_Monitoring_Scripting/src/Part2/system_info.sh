#!/bin/bash

collect_system_info() {
  echo "HOSTNAME = $(hostname)"
  echo "TIMEZONE = $(timedatectl | grep "Time zone" | awk '{print $3, $4, $5}')"
  echo "USER = $USER"
  echo "OS = $(lsb_release -ds)"
  echo "DATE = $(date '+%d %B %Y %H:%M:%S')"
  echo "UPTIME = $(uptime -p)"
  echo "UPTIME_SEC = $(cat /proc/uptime | awk '{print $1}')"
  echo "IP = $(hostname -I | awk '{print $1}')"
  echo "MASK = $(ip -o -f inet addr show | awk '/scope global/ {print $4}' | cut -d/ -f2 | head -1)"
  echo "GATEWAY = $(ip r | grep default | awk '{print $3}')"
  
  ram_total=$(free -g | awk '/Mem/ {printf "%.3f", $2/1024}')
  ram_used=$(free -g | awk '/Mem/ {printf "%.3f", $3/1024}')
  ram_free=$(free -g | awk '/Mem/ {printf "%.3f", $4/1024}')
  echo "RAM_TOTAL = $ram_total GB"
  echo "RAM_USED = $ram_used GB"
  echo "RAM_FREE = $ram_free GB"
  
  disk_data=$(df / | awk 'NR==2 {printf "%.2f %.2f %.2f", $2/1024, $3/1024, $4/1024}')
  echo "SPACE_ROOT = $(echo $disk_data | awk '{print $1}') MB"
  echo "SPACE_ROOT_USED = $(echo $disk_data | awk '{print $2}') MB"
  echo "SPACE_ROOT_FREE = $(echo $disk_data | awk '{print $3}') MB"
}
    