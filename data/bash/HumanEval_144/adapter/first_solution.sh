#!/usr/bin/env bash

# Usage: _gcd A B
# Write the greatest common divisor of A and B to stdout.
_gcd() {
  local a=$1 b=$2 t
  while (( b != 0 )); do
    t=$(( a % b ))
    a=$b
    b=$t
  done
  printf '%s\n' "$a"
}

# Usage: simplify X N
#
# Simplify the expression X * N. Return exit status 0 (true) if X * N
# evaluates to a whole number, and exit status 1 (false) otherwise.
# Nothing is written to stdout.
#
# Both X and N are strings that represent a fraction, in the format
# <numerator>/<denominator>, where both the numerator and the denominator
# are positive whole numbers.
#
# You can assume that X and N are valid fractions, and do not have zero as
# denominator.
#
# Examples:
#   simplify "1/5" "5/1"     # exit status 0 (true)
#   simplify "1/6" "2/1"     # exit status 1 (false)
#   simplify "7/10" "10/2"   # exit status 1 (false)
simplify() {
  local -i a=$(( 10#${1%%/*} )) b=$(( 10#${1##*/} ))
  local -i c=$(( 10#${2%%/*} )) d=$(( 10#${2##*/} ))
  local -i g

  # Cancel every common factor before any product, so nothing can overflow.
  g=$(_gcd "$a" "$b"); (( a /= g, b /= g ))
  g=$(_gcd "$c" "$d"); (( c /= g, d /= g ))
  g=$(_gcd "$a" "$d"); (( a /= g, d /= g ))
  g=$(_gcd "$c" "$b"); (( c /= g, b /= g ))

  # The product is now in lowest terms: it is whole if its denominator is 1.
  (( b == 1 && d == 1 ))
}
