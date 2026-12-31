# _is_prime N: succeeds if N is a prime number.
_is_prime() {
  local -i n=$1 d
  (( n >= 2 )) || return 1
  (( n < 4 )) && return 0
  (( n % 2 != 0 )) || return 1
  for (( d = 3; d <= n / d; d += 2 )); do
    (( n % d != 0 )) || return 1
  done
  return 0
}

# Usage: x_or_y N X Y
#
# Writes the value of X to stdout if N is a prime number, and the value of Y
# otherwise. N, X and Y are integers.
#
# Examples:
#   x_or_y 7 34 12   # prints 34
#   x_or_y 15 8 5    # prints 5
x_or_y() {
  local n=$1 x=$2 y=$3
  if _is_prime "$n"; then
    printf '%s\n' "$x"
  else
    printf '%s\n' "$y"
  fi
}
