#!/usr/bin/env bash

# remove_duplicates - remove all the integers that occur more than once.
#
# Usage: remove_duplicates [NUMBER...]
#
# From the list of integers given as arguments, remove all elements that occur
# more than once. Keep the order of the elements left the same as in the input.
#
# Arguments:
#   NUMBER...  the integers of the list (none for an empty list)
# Outputs:
#   Writes the remaining integers to stdout, one per line. Writes nothing if
#   no integer remains.
# Returns:
#   0
#
# Example:
#   $ remove_duplicates 1 2 3 2 4
#   1
#   3
#   4
remove_duplicates() {
  local -A count=()
  local n
  for n in "$@"; do
    count[$n]=$(( ${count[$n]:-0} + 1 ))
  done
  for n in "$@"; do
    if (( ${count[$n]} == 1 )); then
      printf '%s\n' "$n"
    fi
  done
  return 0
}
