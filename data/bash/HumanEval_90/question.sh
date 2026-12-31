#!/usr/bin/env bash

# Print the 2nd smallest element of a list of integers.
# Equal values count as one element: the result is the smallest value that is
# strictly greater than the minimum.
#
# Usage: next_smallest [INT...]
#
# Arguments:
#   INT...  the items of the list, one 64-bit integer per word (may be empty)
# Output:
#   The 2nd smallest element on stdout, or nothing if there is no such element.
# Returns:
#   0 in both cases.
#
# Examples:
#   next_smallest 1 2 3 4 5    # prints 2
#   next_smallest 5 1 4 3 2    # prints 2
#   next_smallest              # prints nothing
#   next_smallest 1 1          # prints nothing
next_smallest() {
  echo "not implemented" >&2; return 1
}
