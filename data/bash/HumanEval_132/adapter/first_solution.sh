#!/usr/bin/env bash

# Usage: is_nested STRING
#
# STRING contains only square brackets. Succeed if and only if there is a
# valid subsequence of brackets where at least one bracket in the subsequence
# is nested.
#
# Prints nothing. The result is the exit status: 0 for true, 1 for false.
#
# Examples:
#   is_nested '[[]]'            # exit status 0 (true)
#   is_nested '[]]]]]]][[[[[]'  # exit status 1 (false)
#   is_nested '[][]'            # exit status 1 (false)
#   is_nested '[]'              # exit status 1 (false)
#   is_nested '[[][]]'          # exit status 0 (true)
#   is_nested '[[]][['          # exit status 0 (true)
is_nested() {
  # A nested valid subsequence exists exactly when '[[]]' is a subsequence.
  local s=$1 target='[[]]'
  local -i i matched=0
  for ((i = 0; i < ${#s}; i++)); do
    if [[ ${s:i:1} == "${target:matched:1}" ]]; then
      matched+=1
      if ((matched == ${#target})); then
        return 0
      fi
    fi
  done
  return 1
}
