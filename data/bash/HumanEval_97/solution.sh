# Usage: multiply A B
#
# Takes two integers and writes the product of their unit digits to stdout.
# The unit digit of a negative integer is the last digit of its absolute
# value.
# Assume the input is always valid: A and B are decimal 64-bit integers.
#
# Examples:
#   multiply 148 412      # prints 16
#   multiply 19 28        # prints 72
#   multiply 2020 1851    # prints 0
#   multiply 14 -15       # prints 20
multiply() {
  local a=$1 b=$2
  # The last character of the decimal form is the unit digit, whatever the sign.
  printf '%d\n' "$(( ${a: -1} * ${b: -1} ))"
}
