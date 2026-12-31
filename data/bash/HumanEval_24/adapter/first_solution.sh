# Usage: largest_divisor N
#
# For a given integer N (N >= 2), find the largest number that divides N
# evenly and is smaller than N. Writes the result to stdout.
#
# Example:
#   $ largest_divisor 15
#   5
largest_divisor() {
  local n=$1 i
  # The largest proper divisor is N divided by its smallest prime factor.
  for (( i = 2; i <= n / i; i++ )); do
    if (( n % i == 0 )); then
      printf '%d\n' "$(( n / i ))"
      return 0
    fi
  done
  printf '1\n'
}
