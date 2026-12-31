#!/usr/bin/env bash

# Usage: special_filter [NUM...]
#
# Takes a list of integers, one per argument, and writes to stdout the number
# of integers that are greater than 10 and whose first and last digits are
# both odd (1, 3, 5, 7, 9). With no arguments, the count is 0.
#
# For example:
#   special_filter 15 -73 14 -15         # prints 1
#   special_filter 33 -2 -3 45 21 109    # prints 2
special_filter() {
  local num count=0
  for num in "$@"; do
    if (( num > 10 )) && [[ $num == [13579]*[13579] ]]; then
      count=$((count + 1))
    fi
  done
  printf '%d\n' "$count"
}
