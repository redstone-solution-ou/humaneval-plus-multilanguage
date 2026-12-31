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
  if (( $# == 0 )); then
    echo
    return 0
  fi

  local -a sorted=() result=()
  mapfile -t sorted < <(printf '%s\n' "$@" | sort -n)

  local lo=0 hi=$(( $# - 1 ))
  while (( lo <= hi )); do
    result+=("${sorted[lo]}")
    if (( lo < hi )); then
      result+=("${sorted[hi]}")
    fi
    lo=$(( lo + 1 ))
    hi=$(( hi - 1 ))
  done

  local IFS=' '
  echo "${result[*]}"
}
