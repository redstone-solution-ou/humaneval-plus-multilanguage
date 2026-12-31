#!/usr/bin/env bash

# Usage: encode_shift STRING
#
# Writes to stdout STRING encoded by shifting every character by 5 in the
# alphabet. A character is a Unicode code point (the locale is C.UTF-8), and
# the character with code point C becomes the lowercase letter at the 0-based
# position (C - 97 + 5) mod 26 of the alphabet, where 97 is the code point of
# "a" and the result of mod is always in 0..25.
encode_shift() {
  local s=$1 alphabet=abcdefghijklmnopqrstuvwxyz out= i code
  for ((i = 0; i < ${#s}; i++)); do
    printf -v code '%d' "'${s:i:1}"
    out+=${alphabet:((code - 97 + 5) % 26 + 26) % 26:1}
  done
  printf '%s\n' "$out"
}

# Usage: decode_shift STRING
#
# Takes as its argument a string encoded with the encode_shift function.
# Writes the decoded string to stdout.
#
# A character is a Unicode code point, not a byte (the locale is C.UTF-8).
# STRING can hold any characters, also non-ASCII ones: each character is
# shifted back by 5 with the same rule as in encode_shift, so the character
# with code point C becomes the lowercase letter at the 0-based position
# (C - 97 - 5) mod 26 of the alphabet, with the result of mod in 0..25.
# The output has exactly one lowercase letter for each character of STRING.
#
# Examples:
#   decode_shift "mjqqt"    # prints: hello
#   decode_shift "é"        # prints: b    (code point 233)
decode_shift() {
  local s=$1 alphabet=abcdefghijklmnopqrstuvwxyz out= i code
  for ((i = 0; i < ${#s}; i++)); do
    printf -v code '%d' "'${s:i:1}"
    out+=${alphabet:((code - 97 - 5) % 26 + 26) % 26:1}
  done
  printf '%s\n' "$out"
}
