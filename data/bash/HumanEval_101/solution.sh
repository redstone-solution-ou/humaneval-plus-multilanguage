#!/usr/bin/env bash

# Usage: words_string STRING
#
# STRING holds words separated by commas or whitespace. Split it into words
# and write the words to stdout, one per line, in order. Consecutive
# separators count as one, so there are no empty words. If STRING has no
# words, write nothing.
#
# Examples:
#   $ words_string "Hi, my name is John"
#   Hi
#   my
#   name
#   is
#   John
#   $ words_string "One, two, three, four, five, six"
#   One
#   two
#   three
#   four
#   five
#   six
words_string() {
  local s=$1
  local -a words=()
  # Turn every separator into a space, then split without globbing.
  s=${s//[,[:space:]]/ }
  IFS=' ' read -ra words <<< "$s"
  if (( ${#words[@]} > 0 )); then
    printf '%s\n' "${words[@]}"
  fi
}
