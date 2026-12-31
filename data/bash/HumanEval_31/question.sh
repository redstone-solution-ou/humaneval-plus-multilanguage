#!/usr/bin/env bash

# Usage: is_prime N
#
# Tests whether the integer N is prime.
# Returns 0 (true) if N is prime, and 1 (false) otherwise.
# Prints nothing. N is a 64-bit integer, and it can be negative.
#
# Examples:
#   $ is_prime 6 && echo yes || echo no
#   no
#   $ is_prime 101 && echo yes || echo no
#   yes
#   $ is_prime 11 && echo yes || echo no
#   yes
#   $ is_prime 13441 && echo yes || echo no
#   yes
#   $ is_prime 61 && echo yes || echo no
#   yes
#   $ is_prime 4 && echo yes || echo no
#   no
#   $ is_prime 1 && echo yes || echo no
#   no
is_prime() {
  echo "not implemented" >&2; return 1
}
