# Succeeds if the decimal digits of $1 read the same in both directions.
_is_palindrome() {
  local s=$1 i
  local len=${#s}
  for ((i = 0; i < len / 2; i++)); do
    [[ ${s:i:1} == "${s:len-1-i:1}" ]] || return 1
  done
  return 0
}

# Usage: even_odd_palindrome N
#
# Given a positive integer N, print the number of even and the number of odd
# integer palindromes that fall within the range 1 to N, inclusive.
# The two counts are written to stdout on one line, separated by a single
# space: "EVEN ODD".
#
# Example 1:
#
#   $ even_odd_palindrome 3
#   1 2
#
#   The integer palindromes are 1, 2, 3. One of them is even, and two of them
#   are odd.
#
# Example 2:
#
#   $ even_odd_palindrome 12
#   4 6
#
#   The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are
#   even, and six of them are odd.
#
# Notes:
#   1. 1 <= N <= 10^3
#   2. The output has the number of even and odd integer palindromes,
#      in that order.
even_odd_palindrome() {
  local n=$1 i even=0 odd=0
  for ((i = 1; i <= n; i++)); do
    if _is_palindrome "$i"; then
      if ((i % 2 == 0)); then
        even=$((even + 1))
      else
        odd=$((odd + 1))
      fi
    fi
  done
  printf '%d %d\n' "$even" "$odd"
}
