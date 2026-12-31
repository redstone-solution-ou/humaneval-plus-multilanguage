#!/usr/bin/env bash

# Print an ordered version of a string.
#
# The ordered version of a string is a string where every word (words are
# separated by spaces) is replaced by a new word with the same characters,
# arranged in ascending order of their ASCII value (code point).
# Note: keep the order of the words and the blank spaces of the sentence.
#
# Usage: anti_shuffle STRING
# Arguments:
#   $1 - the string
# Outputs:
#   Writes the ordered string to stdout, followed by a newline.
#
# Examples:
#   anti_shuffle 'Hi'              # prints: Hi
#   anti_shuffle 'hello'           # prints: ehllo
#   anti_shuffle 'Hello World!!!'  # prints: Hello !!!Wdlor
anti_shuffle() {
  echo "not implemented" >&2; return 1
}
