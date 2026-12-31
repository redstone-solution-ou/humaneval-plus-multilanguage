# Print the sum of the squares of the odd integers in a list of numbers.
# Ignore the numbers that are negative or that are not integers.
#
# An integer is written with digits only, after an optional minus sign.
# A number written with a decimal point or an exponent (0.5, 3.0, 1e3) is
# not an integer.
#
# Usage: double_the_difference [number...]
#   number...  the items of the list, one word for each item
# Output: the sum, a 64-bit integer, on stdout
#
# If the list is empty (no arguments), print 0.
#
# Examples:
#   double_the_difference 1 3 2 0    # prints 10 (1 + 9 + 0 + 0)
#   double_the_difference -1 -2 0    # prints 0
#   double_the_difference 9 -2       # prints 81
#   double_the_difference 0          # prints 0
double_the_difference() {
  local number n sum=0
  for number in "$@"; do
    # Digits only: this skips negative numbers and non-integers.
    [[ $number =~ ^[0-9]+$ ]] || continue
    n=$((10#$number))
    if (( n % 2 != 0 )); then
      sum=$((sum + n * n))
    fi
  done
  printf '%d\n' "$sum"
}
