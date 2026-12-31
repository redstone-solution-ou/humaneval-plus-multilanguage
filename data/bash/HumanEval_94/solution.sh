#!/usr/bin/env bash

# Find the largest prime value in a list of integers and print the sum of its
# digits.
#
# Usage: skjkasdkd INTEGER...
#
# Arguments: the integers of the list, one per word (64-bit, may be negative).
#            The list contains at least one prime.
# Output:    the sum of the decimal digits of the largest prime, on stdout.
#
# Examples:
#   skjkasdkd 0 3 2 1 3 5 7 4 5 5 5 2 181 32 4 32 3 2 32 324 4 3    # prints 10
#   skjkasdkd 1 0 1 8 2 4597 2 1 3 40 1 2 1 2 4 2 5 1               # prints 25
#   skjkasdkd 1 3 1 32 5107 34 83278 109 163 23 2323 32 30 1 9 3    # prints 13
#   skjkasdkd 0 724 32 71 99 32 6 0 5 91 83 0 5 6                   # prints 11
#   skjkasdkd 0 81 12 3 1 21                                        # prints 3
#   skjkasdkd 0 8 1 2 1 7                                           # prints 7
skjkasdkd() {
  local largest i sum=0

  # factor prints "n: p1 p2 ...", so a prime has exactly two fields.
  largest=$(printf '%s\n' "$@" | grep -v '^-' | factor |
    gawk 'NF == 2 { print $2 }' | sort -n | tail -n 1)

  for ((i = 0; i < ${#largest}; i++)); do
    ((sum += ${largest:i:1}))
  done
  printf '%d\n' "$sum"
}
