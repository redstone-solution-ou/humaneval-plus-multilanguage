# Usage: fib N
#
# Print the N-th Fibonacci number to stdout.
# N is a non-negative integer, and the result fits in a 64-bit integer.
#
# Examples:
#   $ fib 10
#   55
#   $ fib 1
#   1
#   $ fib 8
#   21
fib() {
  local n=$1 a=0 b=1 i t
  for ((i = 0; i < n; i++)); do
    t=$((a + b))
    a=$b
    b=$t
  done
  printf '%d\n' "$a"
}
