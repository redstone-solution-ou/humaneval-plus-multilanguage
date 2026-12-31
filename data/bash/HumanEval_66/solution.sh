#!/usr/bin/env bash

# Print the sum of the ASCII codes of the uppercase characters of a string.
# All the other characters are ignored.
#
# Usage: digit_sum STRING
#
# Arguments:
#   $1 - the string (it can be empty)
# Outputs:
#   Writes the sum, a decimal integer, to stdout.
#
# Examples:
#   digit_sum ""         # => 0
#   digit_sum "abAB"     # => 131
#   digit_sum "abcCd"    # => 67
#   digit_sum "helloE"   # => 69
#   digit_sum "woArBld"  # => 131
#   digit_sum "aAaaaXa"  # => 153
digit_sum() {
  local upper=${1//[^[:upper:]]/}
  local -i sum=0 i code
  for ((i = 0; i < ${#upper}; i++)); do
    # A leading quote makes printf give the code of the character.
    printf -v code '%d' "'${upper:i:1}"
    ((sum += code))
  done
  printf '%d\n' "$sum"
}
