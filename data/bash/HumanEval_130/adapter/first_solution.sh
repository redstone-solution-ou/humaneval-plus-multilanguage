#!/usr/bin/env bash

# Everyone knows the Fibonacci sequence, it was studied deeply by mathematicians
# in the last couple of centuries. However, what people don't know is the
# Tribonacci sequence. The Tribonacci sequence is defined by the recurrence:
#   tri(1) = 3
#   tri(n) = 1 + n / 2, if n is even.
#   tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.
# For example:
#   tri(2) = 1 + (2 / 2) = 2
#   tri(4) = 3
#   tri(3) = tri(2) + tri(1) + tri(4)
#          = 2 + 3 + 3 = 8
# You are given a non-negative integer n. Print the first n + 1 numbers of the
# Tribonacci sequence, starting with tri(0).
#
# Usage: tri N
#   N       a non-negative integer
# Output: the n + 1 numbers on one line of stdout, separated by spaces.
#
# Examples:
#   $ tri 3
#   1 3 2 8
tri() {
  local n=$1 i
  local IFS=' '
  local -a seq=()
  for ((i = 0; i <= n; i++)); do
    if ((i % 2 == 0)); then
      seq[i]=$((1 + i / 2))
    elif ((i == 1)); then
      seq[i]=3
    else
      # i + 1 is even, so tri(i + 1) = 1 + (i + 1) / 2
      seq[i]=$((seq[i - 1] + seq[i - 2] + 1 + (i + 1) / 2))
    fi
  done
  printf '%s\n' "${seq[*]}"
}
