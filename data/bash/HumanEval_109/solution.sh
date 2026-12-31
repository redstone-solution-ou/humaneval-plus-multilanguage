#!/usr/bin/env bash

# Usage: move_one_ball [INTEGER...]
#
# The arguments are the N integers of an array, in a random order. Determine
# whether it is possible to get the array sorted in non-decreasing order by
# performing the following operation on it:
#     You are allowed to perform the right shift operation any number of times
#     (including zero).
#
# One right shift operation means shifting all elements of the array by one
# position in the right direction. The last element of the array is moved to
# the starting position in the array, i.e. index 0.
#
# Returns exit status 0 if the sorted array can be obtained by performing the
# above operation, and exit status 1 otherwise. Prints nothing.
# If the array is empty (no arguments), the exit status is 0.
#
# Note: the integers are guaranteed to be unique.
#
# Examples:
#
#   move_one_ball 3 4 5 1 2    # exit status 0
#   Explanation: by performing 2 right shift operations, non-decreasing order
#                can be achieved for the given array.
#
#   move_one_ball 3 5 4 1 2    # exit status 1
#   Explanation: it is not possible to get non-decreasing order for the given
#                array by performing any number of right shift operations.
move_one_ball() {
  local -a arr=("$@")
  local n=$# i descents=0

  # A rotation of a sorted array has at most one descent, going around the
  # array as a circle.
  for ((i = 0; i < n; i++)); do
    if ((arr[i] > arr[(i + 1) % n])); then
      descents=$((descents + 1))
    fi
  done

  ((descents <= 1))
}
