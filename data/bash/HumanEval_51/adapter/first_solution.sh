#!/usr/bin/env bash

# Remove all the vowels (a, e, i, o, u, in lower and upper case) from a string.
#
# Usage: remove_vowels TEXT
#
# Arguments:
#   TEXT - the string to filter; it can be empty and can contain newlines
#
# Output:
#   Writes TEXT without its vowels to stdout, followed by one newline.
#   All the other characters, including newlines, are kept as they are.
#
# Examples:
#   $ remove_vowels ''
#
#   $ remove_vowels $'abcdef\nghijklm'
#   bcdf
#   ghjklm
#   $ remove_vowels 'abcdef'
#   bcdf
#   $ remove_vowels 'aaaaa'
#
#   $ remove_vowels 'aaBAA'
#   B
#   $ remove_vowels 'zbcd'
#   zbcd
remove_vowels() {
  local text=$1
  printf '%s\n' "${text//[aeiouAEIOU]/}"
}
