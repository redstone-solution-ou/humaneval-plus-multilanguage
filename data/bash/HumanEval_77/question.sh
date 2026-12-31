#!/usr/bin/env bash

# Usage: is_cube A
#
# Succeeds if the integer A is the cube of some integer.
#
# Arguments:
#   A  a signed 64-bit integer (you may assume the input is always valid)
#
# Returns:
#   exit status 0 if A is a cube, 1 if it is not; prints nothing to stdout
#
# Examples:
#   is_cube 1     # exit status 0
#   is_cube 2     # exit status 1
#   is_cube -1    # exit status 0
#   is_cube 64    # exit status 0
#   is_cube 0     # exit status 0
#   is_cube 180   # exit status 1
is_cube() {
  echo "not implemented" >&2; return 1
}
