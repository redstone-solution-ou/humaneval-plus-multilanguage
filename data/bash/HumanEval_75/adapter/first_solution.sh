# is_multiply_prime A
#
# Succeeds if the integer A is the product of exactly 3 prime numbers (not
# necessarily distinct), and fails otherwise.
# A is less than 100, and it may be zero or negative.
#
# Arguments:
#   $1 - the integer A
# Returns:
#   exit status 0 if A is the product of 3 primes, 1 if it is not.
#   Nothing is written to stdout.
#
# Example:
#   is_multiply_prime 30   # exit status 0 (30 = 2 * 3 * 5)
is_multiply_prime() {
  local n=$1 p count=0
  if (( n < 2 )); then
    return 1
  fi
  for (( p = 2; p * p <= n; p++ )); do
    while (( n % p == 0 )); do
      (( n /= p, count += 1 ))
    done
  done
  if (( n > 1 )); then
    (( count += 1 ))
  fi
  (( count == 3 ))
}
