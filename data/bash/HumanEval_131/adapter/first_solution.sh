#!/usr/bin/env bash

# Usage: digits N
#
# Given a positive integer N, write the product of its odd digits to stdout.
# Write 0 if all the digits are even.
#
# N is a decimal integer of any length: both N and the product may be too
# large for the 64-bit integers of Bash arithmetic.
#
# For example:
#   digits 1     # prints 1
#   digits 4     # prints 0
#   digits 235   # prints 15
digits() {
  local odd=${1//[!13579]/}
  local expr=1 i

  if [[ -z $odd ]]; then
    echo 0
    return 0
  fi

  for ((i = 0; i < ${#odd}; i++)); do
    expr+="*${odd:i:1}"
  done
  BC_LINE_LENGTH=0 bc <<< "$expr"
}
