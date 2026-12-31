# is_zero X COEFF...: succeeds if X is a zero of the polynomial
# f(x) = COEFF[0] + COEFF[1] * x + ..., that is:
#   - |f(X)| <= 1e-4, or
#   - f(X - d) and f(X + d) have opposite signs, or one of them is 0,
#     with d = 1e-6 * max(1, |X|).
# The terms are added left to right, in doubles.
is_zero() {
  local number='^[-+]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][-+]?[0-9]+)?$'
  [[ $1 =~ $number ]] || return 1
  # gawk -M with the default precision of 53 bits: a float is a double, and
  # x ^ i is correctly rounded. "* 0.5 * 2" makes a float of an integer
  # (exactly as a conversion to a double), so that no sum is an exact
  # integer sum of any size.
  gawk -M -- '
    function value(x,    i, c, p, sum) {
      sum = 0.5 - 0.5
      for (i = 2; i < ARGC; i++) {
        c = ARGV[i] * 0.5 * 2
        p = x ^ (i - 2) * 0.5 * 2
        sum = sum + c * p
      }
      return sum
    }
    BEGIN {
      x = ARGV[1] * 0.5 * 2
      sum = value(x)
      if (sum >= -1e-4 && sum <= 1e-4) exit 0
      a = x < 0 ? -x : x
      d = 1e-6 * (a > 1 ? a : 1)
      lo = value(x - d)
      hi = value(x + d)
      if (lo == 0 || hi == 0) exit 0
      if ((lo < 0 && hi > 0) || (lo > 0 && hi < 0)) exit 0
      exit 1
    }' "$@"
}

# check CASE EXPECTED COEFF...
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  got=$(find_zero "$@")
  if ! is_zero "$got" "$@"; then
    printf 'case %s: find_zero %s: got %q, which is not a zero of these coefficients (expected a zero such as %s)\n' \
      "$c" "$*" "$got" "$expected"
    exit 1
  fi
}
