#!/usr/bin/env bash

# Usage: order_by_points [NUM...]
#
# Sort the given integers in ascending order of the sum of their digits, and
# print them to stdout, one per line. With no arguments, print nothing.
#
# The first digit of a negative number counts as negative: the digits of -12
# are -1 and 2, so their sum is 1.
#
# Note: if several numbers have the same sum of digits, keep them in the order
# of the arguments.
#
# Arguments:
#   NUM...  64-bit integers, one per word
#
# For example:
#   $ order_by_points 1 11 -1 -11 -12
#   -1
#   -11
#   1
#   -12
#   11
#   $ order_by_points      # prints nothing
order_by_points() {
  local n digits sum i
  for n in "$@"; do
    digits=${n#-}
    sum=0
    for ((i = 0; i < ${#digits}; i++)); do
      ((sum += ${digits:i:1}))
    done
    if [[ $n == -* ]]; then
      ((sum -= 2 * ${digits:0:1}))
    fi
    printf '%d %s\n' "$sum" "$n"
  done | sort -s -k1,1n | cut -d ' ' -f 2
}
