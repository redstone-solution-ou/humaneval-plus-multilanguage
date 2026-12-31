#!/usr/bin/env bash

# Check if, in a given list of numbers, any two numbers are closer to each
# other than a given threshold.
#
# Usage: has_close_elements [NUMBER...] THRESHOLD
#
# Arguments:
#   NUMBER...  the list of floating-point numbers (may be empty)
#   THRESHOLD  the last argument, a floating-point number
#
# Numbers are compared as double-precision values.
#
# Returns:
#   exit status 0 (true) if two numbers at different positions differ by
#   strictly less than THRESHOLD, 1 (false) otherwise. Prints nothing.
#
# Examples:
#   $ has_close_elements 1.0 2.0 3.0 0.5 && echo true || echo false
#   false
#   $ has_close_elements 1.0 2.8 3.0 4.0 5.0 2.0 0.3 && echo true || echo false
#   true
has_close_elements() {
  echo "not implemented" >&2; return 1
}
