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
  echo "not implemented" >&2; return 1
}
