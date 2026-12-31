#!/usr/bin/env bash

# Usage: sort_even [NUMBER...]
#
# Takes a list of numbers (integers or decimals), one per argument, and writes
# to stdout a list that is identical to the input at the odd indices, while its
# values at the even indices are the values of the even indices of the input,
# but sorted in ascending numeric order. Indices start at 0.
#
# The result is written on one line, with its items separated by spaces.
# With no arguments, the result is an empty line.
#
# Examples:
#   $ sort_even 1 2 3
#   1 2 3
#   $ sort_even 5 6 3 4
#   3 6 5 4
sort_even() {
  local -a result=("$@") evens=()
  local i
  local IFS=' '

  for ((i = 0; i < $#; i += 2)); do
    evens+=("${result[i]}")
  done

  if (($# > 0)); then
    mapfile -t evens < <(printf '%s\n' "${evens[@]}" | LC_ALL=C sort -g)
  fi

  for ((i = 0; i < $#; i += 2)); do
    result[i]=${evens[i / 2]}
  done

  printf '%s\n' "${result[*]}"
}
