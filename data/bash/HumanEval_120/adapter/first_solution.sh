#!/usr/bin/env bash

# Usage: maximum K N...
#
# Given a non-negative integer K and an array of integers N..., print the K
# largest numbers of the array, sorted in ascending order, one per line.
# Print nothing when K is 0. The exit status is 0.
#
# Example 1:
#
#   $ maximum 3 -3 -4 5
#   -4
#   -3
#   5
#
# Example 2:
#
#   $ maximum 2 4 -4 4
#   4
#   4
#
# Example 3:
#
#   $ maximum 1 -3 2 1 2 -1 -2 1
#   2
#
# Notes:
#   1. The length of the array is in the range [1, 1000].
#   2. The elements of the array are in the range [-1000, 1000].
#   3. 0 <= K <= length of the array.
maximum() {
  local k=$1
  shift
  printf '%s\n' "$@" | sort -n | tail -n "$k"
}
