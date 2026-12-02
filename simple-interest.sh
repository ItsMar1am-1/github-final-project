#!/usr/bin/env bash
# Calculate simple interest: principal * time * annual rate.
set -euo pipefail
read -r -p 'Enter the principal amount: ' p
read -r -p 'Enter the time period in years: ' t
read -r -p 'Enter the annual interest rate (decimal, e.g. 0.05): ' r
for value in "$p" "$t" "$r"; do
    if [[ ! "$value" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
        echo 'Error: enter non-negative numeric values.' >&2
        exit 1
    fi
done
awk -v p="$p" -v t="$t" -v r="$r" 'BEGIN { printf "Simple interest = %.2f\n", p*t*r }'
