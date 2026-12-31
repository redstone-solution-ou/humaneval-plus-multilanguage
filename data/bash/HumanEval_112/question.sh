#!/usr/bin/env bash

# Usage: reverse_delete S C
#
# Delete from the string S every character that is equal to any character of
# the string C, then check whether the resulting string is a palindrome.
# A string is called a palindrome if it reads the same backward as forward
# (the empty string is a palindrome).
#
# Writes two lines to stdout:
#   1. the resulting string (an empty line if no character is left)
#   2. "true" if the resulting string is a palindrome, "false" otherwise
#
# Examples:
#   $ reverse_delete "abcde" "ae"
#   bcd
#   false
#   $ reverse_delete "abcdef" "b"
#   acdef
#   false
#   $ reverse_delete "abcdedcba" "ab"
#   cdedc
#   true
reverse_delete() {
  echo "not implemented" >&2; return 1
}
