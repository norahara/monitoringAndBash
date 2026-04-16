#!/bin/bash


if [ $# -ne 4 ]; then
  echo "❌ 4 ta rang parametri kerak. Masalan: ./main.sh 1 3 4 5"
  exit 1
fi

for param in "$@"; do
  if ! [[ "$param" =~ ^[1-6]$ ]]; then
    echo "❌ Parametrlar 1 dan 6 gacha bo‘lishi kerak."
    exit 1
  fi
done

if [ "$1" == "$2" ]; then
  echo "❌ 1-ustun foni va matni bir xil bo‘lishi mumkin emas!"
  exit 1
fi
if [ "$3" == "$4" ]; then
  echo "❌ 2-ustun foni va matni bir xil bo‘lishi mumkin emas!"
  exit 1
fi

source ./colors.sh

bg1=${bg_colors[$1]}
fg1=${fg_colors[$2]}
bg2=${bg_colors[$3]}
fg2=${fg_colors[$4]}


source ./system_info_color.sh
print_system_info
