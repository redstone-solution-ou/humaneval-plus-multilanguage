# Print the greatest common divisor of two integers a and b.
#
# Usage: greatest_common_divisor A B
#   A, B    integers (64 bits)
# Output: the greatest common divisor of A and B, on one line.
#
# Examples:
#   $ greatest_common_divisor 3 5
#   1
#   $ greatest_common_divisor 25 15
#   5
greatest_common_divisor() {
  local -i a=$1 b=$2 t
  while (( b != 0 )); do
    (( t = a % b, a = b, b = t ))
  done
  (( a < 0 )) && (( a = -a ))
  printf '%d\n' "$a"
}
