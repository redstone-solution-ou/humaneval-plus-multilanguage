#!/usr/bin/env bash

# Usage: is_happy STRING
#
# Check whether STRING is happy or not.
# A string is happy if its length is at least 3 and every 3 consecutive
# letters are distinct.
#
# Returns exit status 0 if STRING is happy, and 1 if it is not.
# Writes nothing to stdout.
#
# Examples:
#   is_happy a       # exit status 1
#   is_happy aa      # exit status 1
#   is_happy abcd    # exit status 0
#   is_happy aabb    # exit status 1
#   is_happy adb     # exit status 0
#   is_happy xyy     # exit status 1
is_happy() {
  local s=$1
  local n=${#s} i a b c

  (( n >= 3 )) || return 1

  for (( i = 0; i + 2 < n; i++ )); do
    a=${s:i:1}
    b=${s:i+1:1}
    c=${s:i+2:1}
    if [[ "$a" == "$b" || "$b" == "$c" || "$a" == "$c" ]]; then
      return 1
    fi
  done
  return 0
}
