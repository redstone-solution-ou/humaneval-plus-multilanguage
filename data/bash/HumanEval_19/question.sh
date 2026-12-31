#!/usr/bin/env bash

# Sort a space-delimited string of number words from smallest to largest.
#
# Usage: sort_numbers NUMBERS
#
# Arguments:
#   NUMBERS  a single word: a space-delimited string of number words from
#            'zero' to 'nine'. Valid choices are 'zero', 'one', 'two', 'three',
#            'four', 'five', 'six', 'seven', 'eight' and 'nine'.
#
# Output:
#   Writes to stdout the string with the numbers sorted from smallest to
#   largest, separated by single spaces.
#
# Example:
#   $ sort_numbers 'three one five'
#   one three five
sort_numbers() {
  echo "not implemented" >&2; return 1
}
