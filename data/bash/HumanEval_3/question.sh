# Usage: below_zero [OPERATION...]
#
# The arguments are the deposit (positive) and withdrawal (negative) operations,
# as integers, on a bank account that starts with a zero balance. Detect whether
# the balance of the account falls below zero at any point.
#
# Exit status: 0 if the balance falls below zero at some point, 1 otherwise.
# Nothing is written to stdout.
#
# Examples:
#   $ below_zero 1 2 3; echo $?
#   1
#   $ below_zero 1 2 -4 5; echo $?
#   0
below_zero() {
  echo "not implemented" >&2; return 1
}
