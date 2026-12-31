#!/usr/bin/env bash

# Usage: circular_shift X SHIFT
#
# Circular shift the digits of the integer X: shift the digits right by SHIFT
# places and write the resulting string of digits to stdout.
# If SHIFT > number of digits, write the digits reversed.
#
# X and SHIFT are non-negative integers. Leading zeros in the result are kept.
#
# Examples:
#   $ circular_shift 12 1
#   21
#   $ circular_shift 12 2
#   12
circular_shift() {
  local digits=$1 places=$2
  local n=${#digits} i out=

  if (( places > n )); then
    for (( i = n - 1; i >= 0; i-- )); do
      out+=${digits:i:1}
    done
  else
    out=${digits:n-places}${digits:0:n-places}
  fi

  printf '%s\n' "$out"
}
