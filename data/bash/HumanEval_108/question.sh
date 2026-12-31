#!/usr/bin/env bash

# Usage: count_nums [INTEGER...]
#
# Takes an array of integers, one per argument, and writes to stdout the number
# of elements whose sum of digits is > 0.
# If a number is negative, then its first signed digit is negative:
# e.g. -123 has signed digits -1, 2, and 3.
#
# The integers are in decimal and can be of any size: they may not fit in the
# 64-bit integers of Bash arithmetic.
#
# Examples:
#   $ count_nums
#   0
#   $ count_nums -1 11 -11
#   1
#   $ count_nums 1 1 2
#   3
count_nums() {
  echo "not implemented" >&2; return 1
}
