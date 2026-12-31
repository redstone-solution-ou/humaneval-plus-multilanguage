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
  local -i n=$1 i
  (( n < 2 )) && return 1
  (( n < 4 )) && return 0
  (( n % 2 == 0 || n % 3 == 0 )) && return 1
  # Every prime above 3 has the form 6k - 1 or 6k + 1.
  # The test i <= n / i avoids the overflow of i * i.
  for (( i = 5; i <= n / i; i += 6 )); do
    (( n % i == 0 || n % (i + 2) == 0 )) && return 1
  done
  return 0
}
