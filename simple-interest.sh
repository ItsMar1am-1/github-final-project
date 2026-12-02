#!/bin/bash
echo "Enter principal:"
read p
echo "Enter time in years:"
read t
echo "Enter annual interest rate (%):"
read r
awk -v p="$p" -v t="$t" -v r="$r" 'BEGIN {print "Simple Interest =", p*t*r/100}'
