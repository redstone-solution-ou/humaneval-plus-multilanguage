#!/usr/bin/env bash

# Usage: count_nums [INTEGER...]
#
# Takes an array of integers, one per argument, and writes to stdout the number
# of elements whose sum of digits is > 0.
# If a number is negative, then its first signed digit is negative:
# e.g. -123 has signed digits -1, 2, and 3.
#
# The integers are in decimal and can be of any size: they may not fit in the
# 64-bit integers of Bash arithmetic.
#
# Examples:
#   $ count_nums
#   0
#   $ count_nums -1 11 -11
#   1
#   $ count_nums 1 1 2
#   3
count_nums() {
  local n digits i sum count=0
  for n in "$@"; do
    digits=${n#-}
    sum=0
    for ((i = 0; i < ${#digits}; i++)); do
      sum=$((sum + ${digits:i:1}))
    done
    if [[ $n == -* ]]; then
      # The first digit was added, but it counts as negative.
      sum=$((sum - 2 * ${digits:0:1}))
    fi
    if ((sum > 0)); then
      count=$((count + 1))
    fi
  done
  printf '%d\n' "$count"
}
