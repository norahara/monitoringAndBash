#!/bin/bash

source ./colors.sh


default_bg1=6  
default_fg1=1  
default_bg2=2  
default_fg2=4  


if [ -f config.cfg ]; then
  source config.cfg
fi


bg1=${column1_background:-$default_bg1}
fg1=${column1_font_color:-$default_fg1}
bg2=${column2_background:-$default_bg2}
fg2=${column2_font_color:-$default_fg2}


for param in $bg1 $fg1 $bg2 $fg2; do
  if ! [[ "$param" =~ ^[1-6]$ ]]; then
    echo "❌ Rang parametri noto‘g‘ri: $param"
    exit 1
  fi
done

if [ "$bg1" == "$fg1" ]; then
  echo "❌ Column 1 fon va matn rangi bir xil!"
  exit 1
fi
if [ "$bg2" == "$fg2" ]; then
  echo "❌ Column 2 fon va matn rangi bir xil!"
  exit 1
fi


bg1=${bg_colors[$bg1]}
fg1=${fg_colors[$fg1]}
bg2=${bg_colors[$bg2]}
fg2=${fg_colors[$fg2]}


source ./system_info_color.sh
print_system_info


echo
echo "Column 1 background = ${column1_background:-default} (${color_names[${column1_background:-$default_bg1}]})"
echo "Column 1 font color = ${column1_font_color:-default} (${color_names[${column1_font_color:-$default_fg1}]})"
echo "Column 2 background = ${column2_background:-default} (${color_names[${column2_background:-$default_bg2}]})"
echo "Column 2 font color = ${column2_font_color:-default} (${color_names[${column2_font_color:-$default_fg2}]})"
