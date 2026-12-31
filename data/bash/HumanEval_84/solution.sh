# Usage: solve N
#
# Given a non-negative integer N, add up its decimal digits and write the
# total to stdout in binary (no prefix, no leading zeros).
#
# Arguments:
#   N  an integer, 0 <= N <= 10000
# Output:
#   the sum of the digits of N, as a string of binary digits
#
# Examples:
#   solve 1000   # the sum of the digits is 1, prints: 1
#   solve 150    # the sum of the digits is 6, prints: 110
#   solve 147    # the sum of the digits is 12, prints: 1100
solve() {
  local n=$1 sum=0 bits='' i
  for (( i = 0; i < ${#n}; i++ )); do
    (( sum += ${n:i:1} ))
  done
  while (( sum > 0 )); do
    bits=$(( sum % 2 ))$bits
    (( sum /= 2 ))
  done
  printf '%s\n' "${bits:-0}"
}
