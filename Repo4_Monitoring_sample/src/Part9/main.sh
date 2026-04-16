#!/bin/bash

METRICS_FILE="/var/www/html/metrics"

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')


RAM_FREE=$(free -m | awk '/Mem:/ {print $4}')


DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')


{
  echo "# HELP system_cpu_usage Total CPU usage in percent"
  echo "# TYPE system_cpu_usage gauge"
  echo "system_cpu_usage $CPU_USAGE"

  echo "# HELP system_ram_free Free RAM in MB"
  echo "# TYPE system_ram_free gauge"
  echo "system_ram_free $RAM_FREE"

  echo "# HELP system_disk_usage Disk usage in percent"
  echo "# TYPE system_disk_usage gauge"
  echo "system_disk_usage $DISK_USAGE"
} > "$METRICS_FILE"
