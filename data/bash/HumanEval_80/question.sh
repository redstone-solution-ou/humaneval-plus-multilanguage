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
  echo "not implemented" >&2; return 1
}
