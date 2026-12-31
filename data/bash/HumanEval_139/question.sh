#!/usr/bin/env bash

# Usage: special_factorial N
#
# The Brazilian factorial is defined as:
#   brazilian_factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
# where n > 0
#
# The function receives an integer N as its argument and writes the special
# factorial of this integer to stdout, as a plain decimal number on one line.
# The result can be far larger than a 64-bit integer, and it must be exact.
#
# For example:
#   $ special_factorial 4
#   288
special_factorial() {
  echo "not implemented" >&2; return 1
}
