#!/usr/bin/env bash

# Usage: sort_third [INTEGER...]
#
# Takes a list of integers, one per argument, and prints a list of the same
# length. At the indices (counting from 0) that are not divisible by three, the
# printed list is identical to the input. At the indices that are divisible by
# three, it has the input values from those indices, sorted in ascending
# numerical order.
#
# The result is written to stdout on one line, with the integers separated by
# single spaces. With no arguments, the line is empty.
#
# Examples:
#   $ sort_third 1 2 3
#   1 2 3
#   $ sort_third 5 6 3 4 8 9 2
#   2 6 3 4 8 9 5
sort_third() {
  local -a l=("$@") thirds=()
  local i
  for ((i = 0; i < ${#l[@]}; i += 3)); do
    thirds+=("${l[i]}")
  done
  if ((${#thirds[@]} > 0)); then
    mapfile -t thirds < <(printf '%s\n' "${thirds[@]}" | sort -n)
  fi
  for ((i = 0; i < ${#l[@]}; i += 3)); do
    l[i]=${thirds[i / 3]}
  done
  local IFS=' '
  printf '%s\n' "${l[*]}"
}
