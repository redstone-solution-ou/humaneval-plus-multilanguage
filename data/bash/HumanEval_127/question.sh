#!/usr/bin/env bash

# Usage: intersection START1 END1 START2 END2
#
# You are given two intervals, where each interval is a pair of integers,
# passed as two consecutive arguments: its start and its end. For example,
# the interval (1, 2) is passed as the words 1 2.
#
# The given intervals are closed, which means that the interval (start, end)
# includes both start and end. For each given interval, it is assumed that its
# start is less than or equal to its end.
#
# Determine whether the length of the intersection of these two intervals is a
# prime number. For example, the intersection of the intervals (1, 3) and
# (2, 4) is (2, 3), whose length is 1, which is not a prime number.
#
# Prints "YES" to stdout if the length of the intersection is a prime number,
# and "NO" otherwise. If the two intervals don't intersect, prints "NO".
#
# Examples:
#   intersection 1 2 2 3      # prints: NO
#   intersection -1 1 0 4     # prints: NO
#   intersection -3 -1 -5 5   # prints: YES
intersection() {
  echo "not implemented" >&2; return 1
}
