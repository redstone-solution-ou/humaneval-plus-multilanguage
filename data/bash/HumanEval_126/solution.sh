# Usage: is_sorted [NUMBER...]
#
# Given a list of numbers, one per argument, tell whether or not they are
# sorted in ascending order. If the list has more than 1 duplicate of the same
# number, the answer is false. Assume no negative numbers and only integers.
# The list may be empty.
#
# Prints nothing. The result is the exit status: 0 for true, 1 for false.
#
# Examples:
#   is_sorted 5                # exit status 0 (true)
#   is_sorted 1 2 3 4 5        # exit status 0 (true)
#   is_sorted 1 3 2 4 5        # exit status 1 (false)
#   is_sorted 1 2 3 4 5 6      # exit status 0 (true)
#   is_sorted 1 2 3 4 5 6 7    # exit status 0 (true)
#   is_sorted 1 3 2 4 5 6 7    # exit status 1 (false)
#   is_sorted 1 2 2 3 3 4      # exit status 0 (true)
#   is_sorted 1 2 2 2 3 4      # exit status 1 (false)
is_sorted() {
  local prev=-1 count=0 n
  for n in "$@"; do
    if (( n < prev )); then
      return 1
    elif (( n == prev )); then
      count=$(( count + 1 ))
      if (( count > 2 )); then
        return 1
      fi
    else
      prev=$n
      count=1
    fi
  done
  return 0
}
