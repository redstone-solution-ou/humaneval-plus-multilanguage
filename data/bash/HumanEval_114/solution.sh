#!/usr/bin/env bash

# Find the minimum sum of any non-empty sub-array (contiguous run of items)
# of an array of integers.
#
# Usage: min_sub_array_sum NUM...
#
# Arguments:
#   NUM...  the items of the array, one 64-bit integer per word (at least one)
# Outputs:
#   Writes the minimum sum to stdout.
#
# Examples:
#   min_sub_array_sum 2 3 4 1 2 4   # prints 1
#   min_sub_array_sum -1 -2 -3      # prints -6
min_sub_array_sum() {
  local min=$1 cur=0 x
  for x in "$@"; do
    # cur is the minimum sum of a sub-array that ends at x.
    (( cur = cur < 0 ? cur + x : x ))
    if (( cur < min )); then
      min=$cur
    fi
  done
  printf '%s\n' "$min"
}
