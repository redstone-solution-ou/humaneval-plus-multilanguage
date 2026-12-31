# Usage: sort_array [INTEGER...]
#
# Sort the given non-negative integers and print them on one line, separated
# by single spaces.
#
# The order is ascending if the sum of the first and the last argument is odd,
# and descending if that sum is even. With no arguments, print an empty line.
#
# Every argument fits in a signed 64-bit integer.
#
# Examples:
#   sort_array                  # prints an empty line
#   sort_array 5                # prints "5"
#   sort_array 2 4 3 0 1 5      # prints "0 1 2 3 4 5"
#   sort_array 2 4 3 0 1 5 6    # prints "6 5 4 3 2 1 0"
sort_array() {
  if (( $# == 0 )); then
    echo
    return 0
  fi

  local IFS=' ' first=$1 last=${*: -1} order=-n
  local -a sorted

  # Only the parity matters, so look at the low bits: no overflow.
  if (( ((first ^ last) & 1) == 0 )); then
    order=-nr
  fi

  mapfile -t sorted < <(printf '%s\n' "$@" | sort "$order")
  printf '%s\n' "${sorted[*]}"
}
