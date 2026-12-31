#!/usr/bin/env bash

# Usage: rounded_avg N M
#
# You are given two positive integers N and M, and your task is to compute the
# average of the integers from N through M (including N and M).
# Round the answer to the nearest integer (a tie goes to the even integer) and
# write it to stdout in binary, with the prefix "0b".
# If N is greater than M, write -1.
#
# Examples:
#   rounded_avg 1 5      # prints 0b11
#   rounded_avg 7 5      # prints -1
#   rounded_avg 10 20    # prints 0b1111
#   rounded_avg 20 33    # prints 0b11010
rounded_avg() {
  local n=$1 m=$2

  if (( n > m )); then
    printf '%s\n' -1
    return 0
  fi

  # The average of consecutive integers is the average of the two ends.
  local sum=$(( n + m ))
  local avg=$(( sum / 2 ))
  # On a tie (odd sum), round to the even neighbour.
  if (( sum % 2 == 1 && avg % 2 == 1 )); then
    avg=$(( avg + 1 ))
  fi

  local bits=""
  while (( avg > 0 )); do
    bits=$(( avg % 2 ))$bits
    avg=$(( avg / 2 ))
  done
  printf '0b%s\n' "${bits:-0}"
}
