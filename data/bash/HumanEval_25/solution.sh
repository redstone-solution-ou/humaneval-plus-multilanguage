#!/usr/bin/env bash

# Usage: factorize N
#
# Print the prime factors of the integer N to stdout, one per line, in order
# from smallest to largest.
# Each factor is printed as many times as it appears in the factorization, so
# N is equal to the product of all the printed factors.
#
# Examples:
#   $ factorize 8
#   2
#   2
#   2
#   $ factorize 25
#   5
#   5
#   $ factorize 70
#   2
#   5
#   7
factorize() {
  local -i n=$1 d=3

  while (( n > 1 && n % 2 == 0 )); do
    printf '%d\n' 2
    (( n /= 2 ))
  done

  while (( d <= n / d )); do
    if (( n % d == 0 )); then
      printf '%d\n' "$d"
      (( n /= d ))
    else
      (( d += 2 ))
    fi
  done

  if (( n > 1 )); then
    printf '%d\n' "$n"
  fi
  return 0
}
