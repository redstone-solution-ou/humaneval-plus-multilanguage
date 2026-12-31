#!/usr/bin/env bash

# Usage: can_arrange [NUMBER...]
#
# Print the largest index (counting from 0) of an element which is not greater
# than or equal to the element immediately preceding it. If no such element
# exists, print -1. The elements are given as separate arguments; they are
# integers or decimal numbers, possibly negative, and contain no duplicate
# values. The list may be empty.
#
# Examples:
#   can_arrange 1 2 4 3 5    # prints 3
#   can_arrange 1 2 3        # prints -1
can_arrange() {
  # gawk compares the numbers as doubles; ARGV[1] is the element at index 0.
  gawk -- 'BEGIN {
    result = -1
    for (i = ARGC - 1; i >= 2; i--) {
      if (ARGV[i] + 0 < ARGV[i - 1] + 0) {
        result = i - 1
        break
      }
    }
    print result
  }' "$@"
}
