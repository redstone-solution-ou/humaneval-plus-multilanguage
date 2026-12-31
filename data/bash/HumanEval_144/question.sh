#!/usr/bin/env bash

# Usage: simplify X N
#
# Simplify the expression X * N. Return exit status 0 (true) if X * N
# evaluates to a whole number, and exit status 1 (false) otherwise.
# Nothing is written to stdout.
#
# Both X and N are strings that represent a fraction, in the format
# <numerator>/<denominator>, where both the numerator and the denominator
# are positive whole numbers.
#
# You can assume that X and N are valid fractions, and do not have zero as
# denominator.
#
# Examples:
#   simplify "1/5" "5/1"     # exit status 0 (true)
#   simplify "1/6" "2/1"     # exit status 1 (false)
#   simplify "7/10" "10/2"   # exit status 1 (false)
simplify() {
  echo "not implemented" >&2; return 1
}
