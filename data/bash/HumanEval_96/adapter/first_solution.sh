# Usage: count_up_to N
#
# Print all the prime numbers that are strictly less than N, where N is a
# non-negative integer. The primes are written to stdout in ascending order,
# one per line. If there are none, nothing is printed.
#
# Examples:
#   count_up_to 5     # prints 2 3 (one per line)
#   count_up_to 11    # prints 2 3 5 7 (one per line)
#   count_up_to 0     # prints nothing
#   count_up_to 20    # prints 2 3 5 7 11 13 17 19 (one per line)
#   count_up_to 1     # prints nothing
#   count_up_to 18    # prints 2 3 5 7 11 13 17 (one per line)
count_up_to() {
  local n=$1 i j
  local -a composite=()

  for ((i = 2; i < n; i++)); do
    if [[ -n ${composite[i]-} ]]; then
      continue
    fi
    printf '%d\n' "$i"
    for ((j = i * i; j < n; j += i)); do
      composite[j]=1
    done
  done
  return 0
}
