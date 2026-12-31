#!/usr/bin/env bash

# Usage: count_upper STRING
#
# Count the uppercase vowels (A, E, I, O, U) at the even indices of STRING.
# Indices count characters and start at 0.
#
# Arguments:
#   $1 - the string (may be empty)
# Outputs:
#   Writes the count, a decimal integer, to stdout.
#
# Examples:
#   count_upper 'aBCdEf'    # prints 1
#   count_upper 'abcdefg'   # prints 0
#   count_upper 'dBBE'      # prints 0
count_upper() {
  echo "not implemented" >&2; return 1
}
