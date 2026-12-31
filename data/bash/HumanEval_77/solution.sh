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
  local a=$1
  # 2097152^3 = 2^63, so the root of any 64-bit integer is in this range.
  local lo=0 hi=2097152 mid

  # Work with -|a|: unlike |a|, it never overflows.
  if (( a > 0 )); then
    (( a = -a ))
  fi

  # Find the smallest root lo with -(lo^3) <= a.
  while (( lo < hi )); do
    (( mid = (lo + hi) / 2 ))
    if (( -mid * mid * mid > a )); then
      (( lo = mid + 1 ))
    else
      (( hi = mid ))
    fi
  done

  (( -lo * lo * lo == a ))
}
