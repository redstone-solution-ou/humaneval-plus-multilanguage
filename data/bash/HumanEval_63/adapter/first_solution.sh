#!/usr/bin/env bash

# Usage: fibfib N
#
# The FibFib number sequence is a sequence similar to the Fibonacci sequence
# that's defined as follows:
#   fibfib 0 == 0
#   fibfib 1 == 0
#   fibfib 2 == 1
#   fibfib n == fibfib n-1 + fibfib n-2 + fibfib n-3
#
# Efficiently computes the N-th element of the fibfib number sequence and
# writes it to stdout, as a decimal integer on one line.
#
# Arguments:
#   N  a non-negative integer
#
# The result can be larger than a 64-bit integer: it must be exact, with all
# its digits.
#
# Examples:
#   $ fibfib 1
#   0
#   $ fibfib 5
#   4
#   $ fibfib 8
#   24
fibfib() {
  local n=$1
  # bc has arbitrary precision; BC_LINE_LENGTH=0 disables line wrapping.
  BC_LINE_LENGTH=0 bc <<EOF
a = 0
b = 0
c = 1
for (i = 0; i < $n; i++) {
  t = a + b + c
  a = b
  b = c
  c = t
}
a
EOF
}
