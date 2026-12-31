#!/usr/bin/env bash

# Find how many times a given substring can be found in the original string.
# Count overlapping cases.
#
# Usage: how_many_times STRING SUBSTRING
#   STRING     the original string
#   SUBSTRING  the substring to look for (literal text, not a pattern)
# Output: the number of occurrences, as an integer, on stdout
#
# Examples:
#   $ how_many_times '' 'a'
#   0
#   $ how_many_times 'aaa' 'a'
#   3
#   $ how_many_times 'aaaa' 'aa'
#   3
how_many_times() {
  local string=$1 substring=$2
  local -i i count=0 len=${#substring}
  local -i last=$(( ${#string} - len ))

  for (( i = 0; i <= last; i++ )); do
    if [[ "${string:i:len}" == "$substring" ]]; then
      count+=1
    fi
  done

  printf '%d\n' "$count"
}
