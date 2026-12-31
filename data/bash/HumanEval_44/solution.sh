#!/usr/bin/env bash

# Change the numerical base of the non-negative integer x to base.
# Writes the string representation after the conversion to stdout.
# Base numbers are less than 10.
#
# Usage: change_base X BASE
#
# Examples:
#   $ change_base 8 3
#   22
#   $ change_base 8 2
#   1000
#   $ change_base 7 2
#   111
change_base() {
  local -i x=$1 base=$2
  local digits=""
  if (( x == 0 )); then
    digits=0
  fi
  while (( x > 0 )); do
    digits=$(( x % base ))$digits
    (( x /= base ))
  done
  printf '%s\n' "$digits"
}
