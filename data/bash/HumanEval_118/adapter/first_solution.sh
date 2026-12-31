#!/usr/bin/env bash

# Usage: get_closest_vowel WORD
#
# Finds the vowel closest to the right end of WORD that stands between two
# consonants (case sensitive), and prints it to stdout.
#
# Vowels at the beginning and at the end of WORD don't count. Prints an empty
# line if no vowel meets the above condition.
#
# You may assume that WORD contains English letters only.
#
# Examples:
#   get_closest_vowel "yogurt"   # prints "u"
#   get_closest_vowel "FULL"     # prints "U"
#   get_closest_vowel "quick"    # prints ""
#   get_closest_vowel "ab"       # prints ""
get_closest_vowel() {
  local word=$1 i
  for (( i = ${#word} - 2; i > 0; i-- )); do
    if [[ ${word:i-1:3} == [!aeiouAEIOU][aeiouAEIOU][!aeiouAEIOU] ]]; then
      printf '%s\n' "${word:i:1}"
      return 0
    fi
  done
  printf '\n'
}
