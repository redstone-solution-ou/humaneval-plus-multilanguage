#!/usr/bin/env bash

# Convert a number from decimal form to binary format.
#
# Usage: decimal_to_binary DECIMAL
#
# DECIMAL is a non-negative integer written in base 10. It can be larger than
# the 64-bit integers of Bash arithmetic (for example 2^100).
#
# Writes to stdout a string in which each character represents a binary digit,
# '0' or '1'. There is an extra couple of characters 'db' at the beginning and
# at the end of the string. The extra characters are there to help with the
# format.
#
# Examples:
#   decimal_to_binary 15   # prints db1111db
#   decimal_to_binary 32   # prints db100000db
decimal_to_binary() {
  echo "not implemented" >&2; return 1
}
