#!/usr/bin/env bash

# Print only the positive numbers of a list.
#
# Usage: get_positive [NUMBER...]
#
# Arguments: the items of the list, one word for each number. The numbers are
#            integers or decimal numbers (such as 5, -4, 0.5 or -2.2). The list
#            can be empty.
# Output:    the numbers greater than 0, unchanged and in their original
#            order, one per line. Nothing if there are none.
#
# Examples:
#   $ get_positive -1 2 -4 5 6
#   2
#   5
#   6
#   $ get_positive 5 3 -5 2 -3 3 9 0 123 1 -10
#   5
#   3
#   2
#   3
#   9
#   123
#   1
get_positive() {
  local x mantissa
  for x in "$@"; do
    # A number is positive if it has no minus sign and its mantissa has a
    # nonzero digit.
    mantissa=${x%%[eE]*}
    if [[ $mantissa != -* && $mantissa == *[1-9]* ]]; then
      printf '%s\n' "$x"
    fi
  done
  return 0
}
