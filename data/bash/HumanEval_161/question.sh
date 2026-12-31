#!/usr/bin/env bash

# Usage: solve STRING
#
# Swap the case of every letter of STRING: a lowercase letter becomes
# uppercase and an uppercase letter becomes lowercase. Every other character
# stays as it is. If STRING contains no letters, reverse it instead.
#
# STRING is UTF-8 text (the locale is C.UTF-8). A character is a Unicode code
# point, not a byte. A letter is a character of the Unicode general category
# L, so a letter without case (for example "日") is a letter that stays as it
# is. The case mapping is the full Unicode mapping of each character by itself,
# so one letter can become several characters ("ß" becomes "SS").
#
# Writes the resulting string to stdout, followed by one newline.
#
# Examples:
#   solve "1234"    # prints: 4321
#   solve "ab"      # prints: AB
#   solve "#a@C"    # prints: #A@c
solve() {
  echo "not implemented" >&2; return 1
}
