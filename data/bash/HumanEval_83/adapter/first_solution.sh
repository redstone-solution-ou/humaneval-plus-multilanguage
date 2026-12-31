#!/usr/bin/env bash

# Given a positive integer n, print the count of the n-digit positive integers
# that start or end with 1.
#
# The count can be far larger than a 64-bit integer: print all of its decimal
# digits on a single line.
#
# Usage: starts_one_ends N
# Arguments:
#   N - a positive integer
# Outputs:
#   Writes the count to stdout.
starts_one_ends() {
  local n=$1 zeros
  if (( n == 1 )); then
    echo 1
    return
  fi
  # For n >= 2 the count is 18 * 10^(n-2): "18" followed by n-2 zeros.
  printf -v zeros '%*s' "$(( n - 2 ))" ''
  printf '18%s\n' "${zeros// /0}"
}
