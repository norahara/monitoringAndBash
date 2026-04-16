#!/bin/bash

if [ $# -ne 1 ]; then
  echo "❌ 1 ta argument kerak: katalog yo‘li (masalan: /var/log/)"
  exit 1
fi

path="$1"

if [[ ! -d "$path" ]]; then
  echo "❌ Bu yo‘l katalog emas: $path"
  exit 1
fi

source ./analyzer.sh
analyze_directory "$path"
