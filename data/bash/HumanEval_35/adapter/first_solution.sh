# Usage: max_element NUMBER...
#
# Print the maximum element of a list to stdout.
# The list is given as one word per item, and has at least one item.
# The items are integers or decimal numbers (double precision), possibly negative.
#
# Examples:
#   $ max_element 1 2 3
#   3
#   $ max_element 5 3 -5 2 -3 3 9 0 123 1 -10
#   123
max_element() {
  printf '%s\n' "$@" | gawk '
    NR == 1 || $1 + 0 > max { max = $1 + 0; word = $1 }
    END { print word }
  '
}
