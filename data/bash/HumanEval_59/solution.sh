# Usage: largest_prime_factor N
#
# Print the largest prime factor of the integer N to stdout.
# Assume N > 1 and is not a prime.
#
# Examples:
#   $ largest_prime_factor 13195
#   29
#   $ largest_prime_factor 2048
#   2
largest_prime_factor() {
  local -i n=$1 factor=2 largest=1
  while (( factor <= n / factor )); do
    if (( n % factor == 0 )); then
      largest=factor
      (( n /= factor ))
    else
      (( factor += 1 ))
    fi
  done
  if (( n > 1 )); then
    largest=n
  fi
  printf '%d\n' "$largest"
}
