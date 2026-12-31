#!/usr/bin/env bash

# Usage: sum_squares [NUMBER...]
#
# You are given a list of numbers, one per argument. Each number is an integer
# or a decimal number, and may be negative.
# Round each number up to the nearest integer (ceiling) first, then write the
# sum of the squares of the rounded numbers to stdout, as an integer.
# With no arguments, the sum is 0.
#
# Examples:
#   sum_squares 1 2 3       # prints 14
#   sum_squares 1 4 9       # prints 98
#   sum_squares 1 3 5 7     # prints 84
#   sum_squares 1.4 4.2 0   # prints 29
#   sum_squares -2.4 1 1    # prints 6
sum_squares() {
  echo "not implemented" >&2; return 1
}
