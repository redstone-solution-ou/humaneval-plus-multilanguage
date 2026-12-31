# Usage: incr_list [NUMBER...]
#
# Print the numbers given as arguments, each incremented by 1, on one line
# and separated by single spaces. With no arguments, print an empty line.
#
# Each NUMBER is a 64-bit integer or a decimal number such as -3.4.
# An integer gives an integer. For a decimal number, a small floating-point
# rounding error in the result is accepted.
#
# Examples:
#   $ incr_list 1 2 3
#   2 3 4
#   $ incr_list 5 3 5 2 3 3 9 0 123
#   6 4 6 3 4 4 10 1 124
incr_list() {
  local x IFS=' '
  local -a out=()
  for x in "$@"; do
    if [[ $x =~ ^-?[0-9]+$ ]]; then
      out+=("$((x + 1))")
    else
      out+=("$(gawk 'BEGIN { printf "%.15g", ARGV[1] + 1 }' "$x")")
    fi
  done
  printf '%s\n' "${out[*]}"
}
