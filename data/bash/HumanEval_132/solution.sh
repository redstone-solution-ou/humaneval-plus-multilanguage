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
  # A nested valid subsequence (the characters need not be adjacent) exists
  # exactly when '[[]]' is one: two ']' after the second '['.
  local s=$1
  local -i i n=${#s} opens=0 closes=0
  for ((i = 0; i < n; i++)); do
    if [[ ${s:i:1} == '[' ]]; then
      opens+=1
    elif ((opens >= 2)) && [[ ${s:i:1} == ']' ]]; then
      closes+=1
      ((closes >= 2)) && return 0
    fi
  done
  return 1
}
