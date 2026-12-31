#!/usr/bin/env bash

# Add two numbers x and y.
#
# Usage: add X Y
#   X, Y  decimal integers of any size, with an optional leading "-"
#         (they can be outside the 64-bit range of Bash arithmetic)
# Writes the sum to stdout as a plain decimal integer on one line.
#
# Examples:
#   $ add 2 3
#   5
#   $ add 5 7
#   12
add() {
  # BC_LINE_LENGTH=0 stops bc from wrapping long results.
  BC_LINE_LENGTH=0 bc <<< "$1 + $2"
}
