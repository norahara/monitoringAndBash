#!/bin/bash

validate_input() {
    local input="$1"

    
    if [ -z "$input" ]; then
        echo "Error: No input provided."
        return 1
    fi

    
    if [[ "$input" =~ ^[0-9]+$ ]]; then
        echo "Invalid input"
        return 1
    fi

    return 0
}
