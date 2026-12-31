#!/usr/bin/env bash

# Usage: _is_prime N
# Succeeds (exit status 0) if N is prime, and fails otherwise.
_is_prime() {
  local n=$1
  (( n >= 2 )) || return 1
  # factor prints "N: p1 p2 ...", so a prime has itself as its only factor.
  [[ $(factor "$n") == "$n: $n" ]]
}

# Usage: prime_fib N
#
# Writes to stdout the N-th number that is both a Fibonacci number and prime.
# N is a positive integer (counting starts at 1), and the result fits in a
# signed 64-bit integer.
#
# Examples:
#   $ prime_fib 1
#   2
#   $ prime_fib 2
#   3
#   $ prime_fib 3
#   5
#   $ prime_fib 4
#   13
#   $ prime_fib 5
#   89
prime_fib() {
  local n=$1
  local a=1 b=2 count=0 next
  while true; do
    if _is_prime "$b"; then
      count=$(( count + 1 ))
      if (( count >= n )); then
        printf '%s\n' "$b"
        return 0
      fi
    fi
    next=$(( a + b ))
    a=$b
    b=$next
  done
}
