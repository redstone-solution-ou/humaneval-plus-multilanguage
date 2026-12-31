# Usage: by_length [INTEGER...]
#
# Given integers as arguments, keep those between 1 and 9 inclusive, sort them,
# reverse the resulting order, and replace each digit by its name from
# "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
# Write the names to stdout, one per line.
#
# For example:
#   by_length 2 1 1 4 5 8 2 3
#     sorted:   1 1 2 2 3 4 5 8
#     reversed: 8 5 4 3 2 2 1 1
#     prints:
#       Eight
#       Five
#       Four
#       Three
#       Two
#       Two
#       One
#       One
#
# With no arguments, print nothing:
#   by_length
#
# Ignore any integer outside the range 1 to 9:
#   by_length 1 -1 55
#     prints:
#       One
by_length() {
  local -a names=("" One Two Three Four Five Six Seven Eight Nine)
  local digit n
  for ((digit = 9; digit >= 1; digit--)); do
    for n in "$@"; do
      if ((n == digit)); then
        printf '%s\n' "${names[digit]}"
      fi
    done
  done
}
