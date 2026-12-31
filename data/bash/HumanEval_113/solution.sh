# Usage: odd_count [STRING...]
#
# Given a list of strings as arguments, where each string consists of only
# digits, write one line to stdout for each argument, in order.
# The line for the i-th argument should be "the number of odd elements in the
# string i of the input." where all the i's should be replaced by the number
# of odd digits in the i-th argument.
# With no arguments, write nothing.
#
# Examples:
#   $ odd_count 1234567
#   the number of odd elements 4n the str4ng 4 of the 4nput.
#   $ odd_count 3 11111111
#   the number of odd elements 1n the str1ng 1 of the 1nput.
#   the number of odd elements 8n the str8ng 8 of the 8nput.
odd_count() {
  local s odd n
  for s in "$@"; do
    odd=${s//[^13579]/}
    n=${#odd}
    printf '%s\n' "the number of odd elements ${n}n the str${n}ng ${n} of the ${n}nput."
  done
}
