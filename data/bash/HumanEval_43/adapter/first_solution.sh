#!/usr/bin/env bash

# Usage: pairs_sum_to_zero [INTEGER...]
#
# pairs_sum_to_zero takes a list of integers as its arguments, one word per
# integer (no arguments is the empty list).
# It returns 0 (true) if there are two distinct elements in the list (elements
# at two different positions) that sum to zero, and 1 (false) otherwise.
# The result is the exit status only: nothing is written to stdout.
#
# Examples:
#   $ pairs_sum_to_zero 1 3 5 0 && echo true || echo false
#   false
#   $ pairs_sum_to_zero 1 3 -2 1 && echo true || echo false
#   false
#   $ pairs_sum_to_zero 1 2 3 7 && echo true || echo false
#   false
#   $ pairs_sum_to_zero 2 4 -5 3 5 7 && echo true || echo false
#   true
#   $ pairs_sum_to_zero 1 && echo true || echo false
#   false
pairs_sum_to_zero() {
  local -A seen=()
  local x neg
  for x in "$@"; do
    neg=$(( -x ))
    if [[ -n ${seen[$neg]+set} ]]; then
      return 0
    fi
    seen[$x]=1
  done
  return 1
}
