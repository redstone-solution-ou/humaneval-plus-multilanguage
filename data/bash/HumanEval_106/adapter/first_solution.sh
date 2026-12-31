# Usage: f N
#
# Prints a list of N integers, one per line. The element at index i is the
# factorial of i if i is even, or the sum of the numbers from 1 to i otherwise.
# i starts from 1.
# The factorial of i is the multiplication of the numbers from 1 to i
# (1 * 2 * ... * i).
#
# N is a non-negative integer. When N is 0, nothing is printed.
# The factorials can exceed 64 bits: they are printed exactly, as plain
# decimal integers, each one on a single line.
#
# Example:
#   $ f 5
#   1
#   2
#   6
#   24
#   15
f() {
  local n=$1
  # BC_LINE_LENGTH=0 stops bc from wrapping long numbers.
  BC_LINE_LENGTH=0 bc <<EOF
p = 1
s = 0
for (i = 1; i <= $n; i++) {
  p = p * i
  s = s + i
  if (i % 2 == 0) p
  if (i % 2 == 1) s
}
EOF
}
