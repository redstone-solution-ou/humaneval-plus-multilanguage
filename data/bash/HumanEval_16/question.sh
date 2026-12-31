#!/usr/bin/env bash

# Given a string, find out how many distinct characters (regardless of case)
# it consists of. Two characters that have the same lowercase form count as one.
#
# The string is UTF-8 text and the locale is C.UTF-8. A character is a Unicode
# code point, not a byte.
#
# Usage: count_distinct_characters STRING
#   STRING  the text to examine (may be empty)
# Output: the number of distinct characters, on stdout
#
# Examples:
#   $ count_distinct_characters 'xyzXYZ'
#   3
#   $ count_distinct_characters 'Jerry'
#   4
count_distinct_characters() {
  echo "not implemented" >&2; return 1
}
