#!/usr/bin/env bash

# Usage: _is_prime N
# Succeeds (exit status 0) if N is a prime number, fails otherwise.
_is_prime() {
  local -i n=$1 i
  (( n >= 2 )) || return 1
  (( n < 4 )) && return 0
  (( n % 2 == 0 || n % 3 == 0 )) && return 1
  for (( i = 5; i * i <= n; i += 6 )); do
    (( n % i == 0 || n % (i + 2) == 0 )) && return 1
  done
  return 0
}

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
  local -i start1=$1 end1=$2 start2=$3 end2=$4
  local -i lo hi
  (( lo = start1 > start2 ? start1 : start2 ))
  (( hi = end1 < end2 ? end1 : end2 ))
  if _is_prime "$(( hi - lo ))"; then
    echo "YES"
  else
    echo "NO"
  fi
}
