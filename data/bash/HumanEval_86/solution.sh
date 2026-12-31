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
  local s=$1 out='' ch code i
  local IFS=
  # Characters of the current word, grouped by code point. An indexed array
  # expands in ascending order of its indices, so the word comes out sorted.
  local -a word=()

  for ((i = 0; i < ${#s}; i++)); do
    ch=${s:i:1}
    if [[ $ch == ' ' ]]; then
      out+="${word[*]} "
      word=()
    else
      printf -v code '%d' "'$ch"
      word[code]+=$ch
    fi
  done
  out+="${word[*]}"

  printf '%s\n' "$out"
}
