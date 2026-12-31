# search INTEGER...
#
# The arguments are a non-empty list of positive integers, one per word.
# Print to stdout the greatest integer that is greater than zero and whose
# frequency is greater than or equal to the value of the integer itself.
# The frequency of an integer is the number of times it appears in the list.
# If no such value exists, print -1.
#
# Examples:
#   search 4 1 2 2 3 1          # prints 2
#   search 1 2 2 3 3 3 4 4 4    # prints 3
#   search 5 5 4 4 4            # prints -1
search() {
  local -A freq=()
  local n best=-1
  for n in "$@"; do
    freq[$n]=$(( ${freq[$n]:-0} + 1 ))
  done
  for n in "${!freq[@]}"; do
    if (( n > 0 && freq[$n] >= n && n > best )); then
      best=$n
    fi
  done
  printf '%s\n' "$best"
}
