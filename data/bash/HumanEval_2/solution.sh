#!/usr/bin/env bash

# Usage: truncate_number NUMBER
#
# A positive floating point number can be decomposed into an integer part
# (the largest integer not greater than the number) and decimals (the
# leftover part, always smaller than 1).
#
# Writes the decimal part of NUMBER to stdout. NUMBER is a double, written in
# decimal or scientific notation (for example 3.5 or 1e-07).
#
# Example:
#   $ truncate_number 3.5
#   0.5
truncate_number() {
  gawk 'BEGIN { x = ARGV[1] + 0; printf "%.17g\n", x - int(x) }' "$1"
}
