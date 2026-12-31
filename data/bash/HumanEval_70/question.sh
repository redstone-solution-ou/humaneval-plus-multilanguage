# Usage: strange_sort_list [INTEGER...]
#
# Given a list of integers as arguments, print the list in strange order.
# Strange sorting is when you start with the minimum value, then take the
# maximum of the remaining integers, then the minimum, and so on.
#
# The result is written to stdout on one line, with the integers separated
# by single spaces. With no arguments, the line is empty.
#
# Examples:
#   strange_sort_list 1 2 3 4    # prints "1 4 2 3"
#   strange_sort_list 5 5 5 5    # prints "5 5 5 5"
#   strange_sort_list            # prints ""
strange_sort_list() {
  echo "not implemented" >&2; return 1
}
