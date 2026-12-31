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
  echo "not implemented" >&2; return 1
}
