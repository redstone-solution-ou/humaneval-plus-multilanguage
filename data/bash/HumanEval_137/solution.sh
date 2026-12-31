#!/usr/bin/env bash

# Usage: compare_one A B
#
# A and B are words that represent real numbers: integers of any size
# (1, -20), or decimal numbers, possibly with an exponent (2.5, 1e-07).
# The decimal separator may be "." or ",".
#
# Compare A and B by their values as double-precision numbers, and write the
# larger one to stdout, exactly as it was given (same digits, same decimal
# separator). Write nothing if the values are equal.
# The exit status is 0 in both cases.
#
# Examples:
#   compare_one 1 2.5      # prints: 2.5
#   compare_one 1 "2,3"    # prints: 2,3
#   compare_one "5,1" 6    # prints: 6
#   compare_one 1 1        # prints nothing
compare_one() {
  gawk -- '
    function num(s) {
      sub(/,/, ".", s)
      sub(/^inf/, "+inf", s)   # gawk reads an infinity only with a sign
      return s + 0
    }
    BEGIN {
      a = num(ARGV[1])
      b = num(ARGV[2])
      if (a > b) print ARGV[1]
      else if (b > a) print ARGV[2]
      exit 0
    }
  ' "$1" "$2"
}
