#!/usr/bin/env bash

# Print 2^n modulo p (be aware of numerics: 2^n itself quickly overflows
# 64-bit arithmetic).
#
# Usage: modp N P
#   N  integer exponent, N >= 0
#   P  integer modulus, 1 <= P < 2^31
# Output: the result, an integer, on stdout.
#
# Examples:
#   $ modp 3 5
#   3
#   $ modp 1101 101
#   2
#   $ modp 0 101
#   1
#   $ modp 3 11
#   8
#   $ modp 100 101
#   1
modp() {
  local n=$1 p=$2
  local result=$((1 % p)) base=$((2 % p))
  while ((n > 0)); do
    if ((n & 1)); then
      result=$((result * base % p))
    fi
    base=$((base * base % p))
    n=$((n >> 1))
  done
  printf '%d\n' "$result"
}
