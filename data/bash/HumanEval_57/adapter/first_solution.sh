#!/usr/bin/env bash

# Usage: monotonic [INTEGER...]
#
# Succeed if the arguments, in the order given, are monotonically increasing
# or decreasing. Equal neighbours are allowed, and an empty list is monotonic.
#
# Arguments: the items of the list, one 64-bit integer per word.
# Output:    none.
# Returns:   0 if the list is monotonic, 1 otherwise.
#
# Examples:
#   $ monotonic 1 2 4 20; echo $?
#   0
#   $ monotonic 1 20 4 10; echo $?
#   1
#   $ monotonic 4 1 0 -10; echo $?
#   0
monotonic() {
  local increasing=1 decreasing=1 prev=${1-} x
  for x in "$@"; do
    if (( x < prev )); then
      increasing=0
    elif (( x > prev )); then
      decreasing=0
    fi
    prev=$x
  done
  (( increasing || decreasing ))
}
