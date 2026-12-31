#!/usr/bin/env bash

# Usage: add_elements K ELEMENT...
#
# Given an integer K and a non-empty list of integers ELEMENT..., print to
# stdout the sum of the elements with at most two digits from the first K
# elements of the list. The minus sign of a negative integer is not a digit.
#
# Example:
#
#   $ add_elements 4 111 21 3 4000 5 6 7 8 9
#   24                  # sum of 21 + 3
#
# Constraints:
#   1. 1 <= number of elements <= 100
#   2. 1 <= K <= number of elements
add_elements() {
  local k=$1 sum=0 x
  shift
  for x in "${@:1:k}"; do
    if (( x >= -99 && x <= 99 )); then
      (( sum += x ))
    fi
  done
  printf '%d\n' "$sum"
}
