#!/usr/bin/env bash

# Usage: closest_integer VALUE
#
# Print to stdout the integer closest to VALUE, a string that represents a
# number. If the number is equidistant from two integers, round it away from
# zero.
#
# Examples:
#   closest_integer "10"      # prints 10
#   closest_integer "15.3"    # prints 15
#
# Note:
#   Rounding away from zero means that if the given number is equidistant from
#   two integers, the one to print is the one that is the farthest from zero.
#   For example, closest_integer "14.5" prints 15 and closest_integer "-14.5"
#   prints -15.
closest_integer() {
  echo "not implemented" >&2; return 1
}
