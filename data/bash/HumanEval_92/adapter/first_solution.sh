# Usage: any_int X Y Z
#
# Takes 3 numbers, each one a word.
# Succeeds (exit status 0) if one of the numbers is equal to the sum of the
# other two, and all the numbers are integers.
# Fails (exit status 1) in any other case. Prints nothing.
#
# An integer is written with only digits, after an optional minus sign, and is
# in the signed 64-bit range (the sum of two of them can be out of this range).
# A number with a decimal point or an exponent is not an integer, even if
# its fractional part is zero: 3.0 is not an integer.
#
# Examples:
#   any_int 5 2 7         # exit status 0 (true)
#   any_int 3 2 2         # exit status 1 (false)
#   any_int 3 -2 1        # exit status 0 (true)
#   any_int 3.6 -2.2 2    # exit status 1 (false)
any_int() {
  local x=$1 y=$2 z=$3 n
  for n in "$x" "$y" "$z"; do
    [[ $n =~ ^-?[0-9]+$ ]] || return 1
  done
  # bc has arbitrary precision, so the sums cannot wrap around.
  [[ $(bc <<< "($x + $y == $z) || ($x + $z == $y) || ($y + $z == $x)") == 1 ]]
}
