#!/usr/bin/env bash

# From a given list of integers, generate a list of the rolling maximum
# element found until the given moment in the sequence.
#
# Usage: rolling_max [NUMBER...]
#
# Arguments: the integers of the list, one per word (possibly none).
# Output:    the rolling maximums on one line of stdout, separated by single
#            spaces (an empty line if there are no numbers).
# Returns:   0
#
# Example:
#   $ rolling_max 1 2 3 2 3 4 2
#   1 2 3 3 3 4 4
rolling_max() {
  local IFS=' '
  local n max=${1:-0}
  local -a result=()
  for n in "$@"; do
    if (( n > max )); then
      max=$n
    fi
    result+=("$max")
  done
  printf '%s\n' "${result[*]}"
}
