#!/usr/bin/env bash

# Given a positive integer n, print the sorted list of the odd numbers in its
# Collatz sequence.
#
# The Collatz conjecture is a conjecture in mathematics that concerns a sequence
# defined as follows: start with any positive integer n. Then each term is
# obtained from the previous term as follows: if the previous term is even, the
# next term is one half of the previous term. If the previous term is odd, the
# next term is 3 times the previous term plus 1. The conjecture is that no matter
# what value of n, the sequence will always reach 1.
#
# Usage: get_odd_collatz n
#   n  a positive integer
# Output: the odd numbers on stdout, one per line, in increasing order.
#
# Notes:
#   1. The sequence stops when it reaches 1: Collatz(1) is just 1.
#   2. n and all the odd numbers of the sequence fit in a signed 64-bit integer,
#      but an even term of the sequence can be larger.
#
# Example:
#   $ get_odd_collatz 5    # the Collatz sequence for 5 is 5 16 8 4 2 1
#   1
#   5
get_odd_collatz() {
  local n=$1
  local -a odds=()

  while (( n % 2 == 0 )); do
    (( n /= 2 ))
  done
  odds+=("$n")

  while (( n != 1 )); do
    # (3n + 1) / 2 for an odd n: it always fits in 64 unsigned bits.
    (( n = n + (n >> 1) + 1 ))
    while (( (n & 1) == 0 )); do
      # Logical shift: the top bit is a value bit here, not a sign.
      (( n = (n >> 1) & 0x7FFFFFFFFFFFFFFF ))
    done
    odds+=("$n")
  done

  printf '%s\n' "${odds[@]}" | sort -n
}
