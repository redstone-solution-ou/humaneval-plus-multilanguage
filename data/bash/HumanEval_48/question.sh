#!/usr/bin/env bash

# Usage: is_palindrome TEXT
#
# Checks if the given string is a palindrome.
# Returns exit status 0 if TEXT is a palindrome, and 1 if it is not.
# Prints nothing.
#
# Examples:
#   $ is_palindrome ''; echo $?
#   0
#   $ is_palindrome 'aba'; echo $?
#   0
#   $ is_palindrome 'aaaaa'; echo $?
#   0
#   $ is_palindrome 'zbcd'; echo $?
#   1
is_palindrome() {
  echo "not implemented" >&2; return 1
}
