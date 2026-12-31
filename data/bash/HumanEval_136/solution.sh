#!/usr/bin/env bash

# Find the largest of the negative integers and the smallest of the positive
# integers in a list.
#
# Usage: largest_smallest_integers [INTEGER...]
#
# Arguments: the integers of the list, one per word (possibly no words at all).
# Output: one line "A B" on stdout, where A is the largest negative integer and
#   B is the smallest positive integer, separated by a single space.
#   If there is no negative integer, A is the word "none"; if there is no
#   positive integer, B is the word "none".
#
# Examples:
#   largest_smallest_integers 2 4 1 3 5 7   # prints "none 1"
#   largest_smallest_integers               # prints "none none"
#   largest_smallest_integers 0             # prints "none none"
largest_smallest_integers() {
  local n neg='' pos=''
  for n in "$@"; do
    if (( n < 0 )); then
      if [[ -z $neg ]] || (( n > neg )); then
        neg=$n
      fi
    elif (( n > 0 )); then
      if [[ -z $pos ]] || (( n < pos )); then
        pos=$n
      fi
    fi
  done
  printf '%s %s\n' "${neg:-none}" "${pos:-none}"
}
