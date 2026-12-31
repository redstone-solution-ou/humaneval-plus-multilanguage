#!/usr/bin/env bash

# Usage: derivative [COEFFICIENT...]
#
# The arguments are the coefficients of a polynomial, constant term first:
#   $1 + $2 * x + $3 * x^2 + ...
# Each coefficient is an integer or a decimal number, and may be negative.
#
# Writes the coefficients of the derivative of this polynomial to stdout, in
# the same order, on one line, separated by single spaces. The line is empty
# when there are fewer than two coefficients. Returns 0.
#
# Examples:
#   $ derivative 3 1 2 4 5
#   1 4 12 20
#   $ derivative 1 2 3
#   2 6
derivative() {
  echo "not implemented" >&2; return 1
}
