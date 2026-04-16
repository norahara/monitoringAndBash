#!/bin/bash


source "$(dirname "$0")/validate_input.sh"

input="$1"

validate_input "$input"
if [ $? -ne 0 ]; then
    echo "Usage: $0 <non-numeric-text>"
    exit 1
fi

echo "$input"
