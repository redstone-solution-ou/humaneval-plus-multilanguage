# Usage: is_equal_to_sum_even N
#
# Evaluate whether the integer N can be written as the sum of exactly
# 4 positive even numbers.
#
# Returns exit status 0 (true) if it can, 1 (false) if it cannot.
# Prints nothing to stdout.
#
# Examples:
#   is_equal_to_sum_even 4    # exit status 1 (false)
#   is_equal_to_sum_even 6    # exit status 1 (false)
#   is_equal_to_sum_even 8    # exit status 0 (true)
is_equal_to_sum_even() {
  local n=$1
  (( n >= 8 && n % 2 == 0 ))
}
