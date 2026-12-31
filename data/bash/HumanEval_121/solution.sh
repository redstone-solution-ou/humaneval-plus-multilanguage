#!/usr/bin/env bash

# Print the sum of all of the odd elements that are in even positions of a
# non-empty list of integers. Positions are counted from 0, so the first
# element is in an even position.
#
# Usage: solution INTEGER...
#
# Arguments:
#   The items of the list, one integer per word.
# Outputs:
#   Writes the sum to stdout.
#
# Examples:
#   solution 5 8 7 1         # prints 12
#   solution 3 3 3 3 3       # prints 9
#   solution 30 13 24 321    # prints 0
solution() {
  local -a lst=("$@")
  local -i i sum=0
  for ((i = 0; i < ${#lst[@]}; i += 2)); do
    # The remainder of a negative odd number is -1, so compare with 0.
    if ((lst[i] % 2 != 0)); then
      sum+=lst[i]
    fi
  done
  printf '%d\n' "$sum"
}
