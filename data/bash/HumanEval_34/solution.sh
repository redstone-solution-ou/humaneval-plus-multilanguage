# Print the sorted unique elements of a list of integers.
#
# Usage: unique [INTEGER...]
#
# Arguments: the items of the list, one 64-bit signed integer per word.
# Output: the distinct integers in ascending order, one per line, on stdout
#         (nothing for an empty list).
#
# Example:
#   $ unique 5 3 5 2 3 3 9 0 123
#   0
#   2
#   3
#   5
#   9
#   123
unique() {
  (( $# > 0 )) || return 0
  printf '%s\n' "$@" | sort -nu
}
