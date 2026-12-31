# Usage: smallest_change [INT...]
#
# Given an array of integers, passed as one argument per element, find the
# minimum number of elements that need to be changed to make the array
# palindromic. A palindromic array is an array that is read the same backwards
# and forwards. In one change, you can change one element to any other element.
#
# Writes the minimum number of changes to stdout. With no arguments, the array
# is empty.
#
# Examples:
#   smallest_change 1 2 3 5 4 7 9 6    # prints 4
#   smallest_change 1 2 3 4 3 2 2      # prints 1
#   smallest_change 1 2 3 2 1          # prints 0
smallest_change() {
  local -a arr=("$@")
  local i j changes=0
  for ((i = 0, j = $# - 1; i < j; i++, j--)); do
    if ((arr[i] != arr[j])); then
      changes=$((changes + 1))
    fi
  done
  printf '%d\n' "$changes"
}
