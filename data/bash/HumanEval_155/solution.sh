# Count the even and the odd decimal digits of an integer.
#
# Usage: even_odd_count NUM
#
# NUM is a decimal integer of any size (it may not fit in 64 bits), with an
# optional leading "-". The sign is not a digit.
# Writes two counts to stdout, on one line, separated by a space: the number
# of even digits, then the number of odd digits.
#
# Examples:
#   even_odd_count -12   # prints: 1 1
#   even_odd_count 123   # prints: 1 2
even_odd_count() {
  local num=$1
  local evens=${num//[!02468]/}
  local odds=${num//[!13579]/}
  echo "${#evens} ${#odds}"
}
