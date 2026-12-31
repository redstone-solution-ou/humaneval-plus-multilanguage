#!/usr/bin/env bash

# Usage: vowels_count WORD
#
# Takes a string representing a word and writes the number of vowels in it
# to stdout. Vowels in this case are 'a', 'e', 'i', 'o', 'u', in lower or
# upper case. Here, 'y' is also a vowel, but only when it is at the end of
# the given word.
#
# Example:
#   $ vowels_count "abcde"
#   2
#   $ vowels_count "ACEDY"
#   3
vowels_count() {
  local word=$1
  local vowels=${word//[^aeiouAEIOU]/}
  local count=${#vowels}
  if [[ $word == *[yY] ]]; then
    count=$((count + 1))
  fi
  printf '%d\n' "$count"
}
