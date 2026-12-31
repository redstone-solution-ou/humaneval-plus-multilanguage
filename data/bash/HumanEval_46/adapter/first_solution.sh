#!/usr/bin/env bash

# Usage: fib4 N
#
# The Fib4 number sequence is a sequence similar to the Fibonacci sequence
# that's defined as follows:
#   fib4 0 -> 0
#   fib4 1 -> 0
#   fib4 2 -> 2
#   fib4 3 -> 0
#   fib4 n -> fib4(n-1) + fib4(n-2) + fib4(n-3) + fib4(n-4)
#
# Efficiently compute the N-th element of the fib4 number sequence (N >= 0) and
# write it to stdout. Do not use recursion.
#
# The result can be far larger than a 64-bit integer: write its exact value, as
# decimal digits on a single line.
#
# Examples:
#   $ fib4 5
#   4
#   $ fib4 6
#   8
#   $ fib4 7
#   14
fib4() {
  local n=$1
  # BC_LINE_LENGTH=0 stops bc from wrapping long numbers.
  BC_LINE_LENGTH=0 bc <<EOF
a = 0
b = 0
c = 2
d = 0
for (i = 0; i < $n; i++) {
  t = a + b + c + d
  a = b
  b = c
  c = d
  d = t
}
a
EOF
}
