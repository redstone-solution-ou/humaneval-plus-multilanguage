#!/usr/bin/env bash

# Usage: poly X COEFF...
#
# Evaluates the polynomial with coefficients COEFF... at the point X.
# Prints xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n
poly() {
  gawk -M -- 'BEGIN {
    x = ARGV[1] + 0
    sum = 0
    for (i = 2; i < ARGC; i++) sum += ARGV[i] * x ^ (i - 2)
    printf "%.17g\n", sum
  }' "$@"
}

# Usage: find_zero COEFF...
#
# The arguments are the integer coefficients of a polynomial, from the constant
# term up to the term of the highest degree.
# find_zero finds x such that poly(x) = 0, and prints x to stdout as a decimal
# number.
# find_zero prints only one zero point, even if there are many.
# Moreover, find_zero only takes an even number of coefficients, with a non-zero
# last coefficient, as it guarantees a solution.
#
# Examples:
#   $ printf '%.2f\n' "$(find_zero 1 2)"          # f(x) = 1 + 2x
#   -0.50
#   $ printf '%.2f\n' "$(find_zero -6 11 -6 1)"   # (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
#   1.00
find_zero() {
  echo "not implemented" >&2; return 1
}
