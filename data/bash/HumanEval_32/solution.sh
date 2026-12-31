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
# number, with enough digits that |poly(x)| <= 1e-4.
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
  # One gawk process does the whole search: Newton first, then bisection
  # if Newton does not converge. f() remembers the best point seen so far.
  gawk -M -- '
    function f(x,    i, sum, a) {
      sum = 0
      for (i = 0; i < n; i++) sum += xs[i] * x ^ i
      a = sum < 0 ? -sum : sum
      if (!seen || a < best) { seen = 1; best = a; best_x = x }
      return sum
    }
    function df(x,    i, sum) {
      sum = 0
      for (i = 1; i < n; i++) sum += xs[i] * i * x ^ (i - 1)
      return sum
    }
    function done() {
      return best < 1e-5
    }
    BEGIN {
      n = ARGC - 1
      for (i = 0; i < n; i++) xs[i] = ARGV[i + 1] + 0

      x = 0
      for (k = 0; k < 1000; k++) {
        fx = f(x)
        if (done()) break
        d = df(x)
        if (d == 0) break
        x = x - fx / d
      }

      if (!done()) {
        lo = -1; hi = 1
        flo = f(lo); fhi = f(hi)
        for (k = 0; k < 200 && (flo > 0) == (fhi > 0); k++) {
          lo *= 2; hi *= 2
          flo = f(lo); fhi = f(hi)
        }
        if ((flo > 0) != (fhi > 0)) {
          for (k = 0; k < 2000 && !done(); k++) {
            mid = (lo + hi) / 2
            if (mid == lo || mid == hi) break
            fmid = f(mid)
            if ((fmid > 0) == (flo > 0)) lo = mid
            else hi = mid
          }
        }
      }

      printf "%.17g\n", best_x
    }' "$@"
}
