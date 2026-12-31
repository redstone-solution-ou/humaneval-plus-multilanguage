#!/usr/bin/env bash

# Usage: sum_to_n N
#
# Sums the integers from 1 to N and writes the sum to stdout.
#
# Arguments:
#   N - a positive integer
# Outputs:
#   The sum 1 + 2 + ... + N, as a decimal integer.
#
# Examples:
#   $ sum_to_n 30
#   465
#   $ sum_to_n 100
#   5050
#   $ sum_to_n 5
#   15
#   $ sum_to_n 10
#   55
#   $ sum_to_n 1
#   1
sum_to_n() {
  local n=$1
  printf '%d\n' "$(( n * (n + 1) / 2 ))"
}
