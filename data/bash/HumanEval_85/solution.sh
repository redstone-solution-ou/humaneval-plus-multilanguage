#!/usr/bin/env bash

# Usage: add INT...
#
# Given a non-empty list of integers, one per argument, add the even elements
# that are at odd indices (indices start at 0, so the first argument is at
# index 0). Writes the sum to stdout.
#
# Examples:
#   add 4 2 6 7    # prints 2
add() {
  local -a lst=("$@")
  local -i i sum=0
  for ((i = 1; i < ${#lst[@]}; i += 2)); do
    if ((lst[i] % 2 == 0)); then
      sum+=${lst[i]}
    fi
  done
  printf '%d\n' "$sum"
}
