#!/usr/bin/env bash

# Sort a space-delimited string of number words from smallest to largest.
#
# Usage: sort_numbers NUMBERS
#
# Arguments:
#   NUMBERS  a single word: a space-delimited string of number words from
#            'zero' to 'nine'. Valid choices are 'zero', 'one', 'two', 'three',
#            'four', 'five', 'six', 'seven', 'eight' and 'nine'.
#
# Output:
#   Writes to stdout the string with the numbers sorted from smallest to
#   largest, separated by single spaces.
#
# Example:
#   $ sort_numbers 'three one five'
#   one three five
sort_numbers() {
  local -a names=(zero one two three four five six seven eight nine)
  local -a words=() sorted=()
  local name word
  local IFS=' '

  read -ra words <<< "$1"
  for name in "${names[@]}"; do
    for word in "${words[@]}"; do
      if [[ $word == "$name" ]]; then
        sorted+=("$word")
      fi
    done
  done
  printf '%s\n' "${sorted[*]}"
}
