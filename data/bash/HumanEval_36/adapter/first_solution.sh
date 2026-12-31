#!/usr/bin/env bash

# Usage: fizz_buzz N
#
# Print the number of times the digit 7 appears in the non-negative integers
# less than N which are divisible by 11 or 13.
#
# Arguments:
#   N  an integer
# Outputs:
#   the count, as a decimal integer, on stdout
#
# Examples:
#   $ fizz_buzz 50
#   0
#   $ fizz_buzz 78
#   2
#   $ fizz_buzz 79
#   3
fizz_buzz() {
  local n=$1 i sevens
  local -i count=0

  # Multiples of 11.
  for ((i = 0; i < n; i += 11)); do
    sevens=${i//[!7]/}
    count+=${#sevens}
  done

  # Multiples of 13 that were not already counted as multiples of 11.
  for ((i = 0; i < n; i += 13)); do
    ((i % 11 == 0)) && continue
    sevens=${i//[!7]/}
    count+=${#sevens}
  done

  printf '%d\n' "$count"
}
