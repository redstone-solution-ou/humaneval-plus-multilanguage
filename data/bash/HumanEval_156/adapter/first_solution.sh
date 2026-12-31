# Usage: int_to_mini_roman NUMBER
#
# Given a positive integer NUMBER, write its roman numeral equivalent
# to stdout, in lowercase.
# Restrictions: 1 <= NUMBER <= 1000
#
# Examples:
#   $ int_to_mini_roman 19
#   xix
#   $ int_to_mini_roman 152
#   clii
#   $ int_to_mini_roman 426
#   cdxxvi
int_to_mini_roman() {
  local -i number=$1 i
  local -a values=(1000 900 500 400 100 90 50 40 10 9 5 4 1)
  local -a numerals=(m cm d cd c xc l xl x ix v iv i)
  local result=""
  for i in "${!values[@]}"; do
    while (( number >= values[i] )); do
      result+=${numerals[i]}
      (( number -= values[i] ))
    done
  done
  printf '%s\n' "$result"
}
