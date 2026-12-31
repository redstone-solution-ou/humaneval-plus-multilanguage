#!/usr/bin/env bash

# Usage: max_fill CAPACITY [ROW...]
#
# You are given a rectangular grid of wells. Each ROW represents a single well.
# It is one word that holds the cells of the row, separated by single spaces,
# and each 1 in a row represents a single unit of water.
# Each well has a corresponding bucket that can be used to extract water from
# it, and all buckets have the same CAPACITY.
# Your task is to use the buckets to empty the wells.
# Write to stdout the number of times you need to lower the buckets.
#
# Examples:
#   max_fill 1 "0 0 1 0" "0 1 0 0" "1 1 1 1"              # prints 6
#   max_fill 2 "0 0 1 1" "0 0 0 0" "1 1 1 1" "0 1 1 1"    # prints 5
#   max_fill 5 "0 0 0" "0 0 0"                            # prints 0
#
# Constraints:
#   * all wells have the same length
#   * 1 <= number of rows <= 10^2
#   * 1 <= number of cells in a row <= 10^2
#   * each cell is 0 or 1
#   * 1 <= CAPACITY <= 10
max_fill() {
  echo "not implemented" >&2; return 1
}
