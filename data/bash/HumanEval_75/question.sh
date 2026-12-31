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
  echo "not implemented" >&2; return 1
}
