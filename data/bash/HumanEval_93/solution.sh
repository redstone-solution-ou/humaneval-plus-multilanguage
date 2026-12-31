#!/usr/bin/env bash

# Usage: encode MESSAGE
#
# Encodes MESSAGE in such a way that it swaps the case of all letters and
# replaces all vowels in the message with the letter that appears 2 places
# ahead of that vowel in the English alphabet.
# Assume only letters (spaces, as in the second example, stay unchanged).
#
# Writes the encoded message to stdout, followed by a newline.
#
# Examples:
#   $ encode 'test'
#   TGST
#   $ encode 'This is a message'
#   tHKS KS C MGSSCGG
encode() {
  local s=${1~~}
  # No replacement letter is itself a vowel, so the order does not matter.
  s=${s//a/c} s=${s//e/g} s=${s//i/k} s=${s//o/q} s=${s//u/w}
  s=${s//A/C} s=${s//E/G} s=${s//I/K} s=${s//O/Q} s=${s//U/W}
  printf '%s\n' "$s"
}
