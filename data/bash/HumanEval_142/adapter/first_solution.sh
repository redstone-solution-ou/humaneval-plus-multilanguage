#!/usr/bin/env bash

# Usage: sum_squares [INT...]
#
# Takes a list of integers, one per argument (each fits in 64 bits).
# Going by the 0-based index of each entry in the list:
#   - an entry whose index is a multiple of 3 is squared;
#   - an entry whose index is a multiple of 4 and not a multiple of 3 is cubed;
#   - every other entry is left unchanged.
# Writes the sum of all the resulting entries to stdout, as a decimal integer.
# The sum must be exact, even when it (or a square or a cube) does not fit in
# 64 bits.
#
# Examples:
#   sum_squares 1 2 3          # prints 6
#   sum_squares                # prints 0
#   sum_squares -1 -5 2 -1 -5  # prints -126
sum_squares() {
  local expr=0 n
  local -i i=0
  for n in "$@"; do
    if (( i % 3 == 0 )); then
      expr+="+($n)^2"
    elif (( i % 4 == 0 )); then
      expr+="+($n)^3"
    else
      expr+="+($n)"
    fi
    i+=1
  done
  # bc has arbitrary precision; the shell arithmetic would overflow.
  BC_LINE_LENGTH=0 bc <<< "$expr"
}
