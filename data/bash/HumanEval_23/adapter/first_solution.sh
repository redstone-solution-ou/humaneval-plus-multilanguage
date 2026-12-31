#!/usr/bin/env bash

# Print the length of a string.
#
# The length is the number of characters, where a character is a Unicode
# code point (not a byte). Strings are UTF-8 and the locale is C.UTF-8.
#
# Usage: strlen STRING
# Arguments:
#   $1 - the string (may be empty)
# Outputs:
#   Writes the length to stdout, as a decimal integer.
#
# Examples:
#   $ strlen ''
#   0
#   $ strlen 'abc'
#   3
strlen() {
  local string=$1
  printf '%d\n' "${#string}"
}
