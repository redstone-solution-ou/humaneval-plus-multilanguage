#!/usr/bin/env bash

# Print the sorted unique common elements of two lists of integers.
#
# Usage: common [L1_ITEM...] -- [L2_ITEM...]
#
# The items of the first list come before the word "--", and the items of the
# second list come after it. Either list can be empty.
# Writes the common elements to stdout in ascending numeric order, one per
# line, and writes nothing if there are none. Returns 0 in both cases.
#
# Examples:
#   $ common 1 4 3 34 653 2 5 -- 5 7 1 5 9 653 121
#   1
#   5
#   653
#   $ common 5 3 2 8 -- 3 2
#   2
#   3
common() {
  echo "not implemented" >&2; return 1
}
