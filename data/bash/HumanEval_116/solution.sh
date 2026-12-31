#!/usr/bin/env bash

# Usage: sort_array [INTEGER...]
#
# Sorts the integers given as arguments in ascending order of the number of
# ones in their binary representation. Integers with the same number of ones
# are sorted by decimal value, in ascending order. For a negative integer,
# count the ones in the binary representation of its absolute value.
#
# Writes the sorted integers to stdout on one line, separated by single
# spaces (an empty line when there are no arguments), and returns 0.
#
# Examples:
#   $ sort_array 1 5 2 3 4
#   1 2 4 3 5
#   $ sort_array -2 -3 -4 -5 -6
#   -4 -2 -6 -5 -3
#   $ sort_array 1 0 2 3 4
#   0 1 2 4 3
sort_array() {
  local x n ones
  local IFS=' '
  local -a sorted=()

  mapfile -t sorted < <(
    for x in "$@"; do
      n=$(( x < 0 ? -x : x ))
      ones=0
      while (( n != 0 )); do
        n=$(( n & (n - 1) ))
        ones=$(( ones + 1 ))
      done
      printf '%d %d\n' "$ones" "$x"
    done | sort -k1,1n -k2,2n | cut -d' ' -f2
  )

  printf '%s\n' "${sorted[*]}"
}
