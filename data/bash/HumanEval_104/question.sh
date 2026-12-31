#!/usr/bin/env bash

# Usage: unique_digits [x...]
#
# Given a list of positive integers, one per argument, print the elements
# that have no even digit, sorted in increasing order.
#
# The result goes to stdout, one integer per line. If no element qualifies
# (or if there are no arguments), nothing is printed.
#
# Examples:
#   $ unique_digits 15 33 1422 1
#   1
#   15
#   33
#   $ unique_digits 152 323 1422 10
#   (prints nothing)
unique_digits() {
  echo "not implemented" >&2; return 1
}
