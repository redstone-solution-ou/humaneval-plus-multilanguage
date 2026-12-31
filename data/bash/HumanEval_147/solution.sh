#!/usr/bin/env bash

# Writes the number of ways to choose 3 items out of $1.
_choose3() {
  local -i m=$1
  echo "$(( m * (m - 1) * (m - 2) / 6 ))"
}

# Usage: get_max_triples N
#
# You are given a positive integer N. Consider the integer array a of length N
# where, for each i (1 <= i <= N), a[i] = i * i - i + 1.
#
# Write to stdout the number of triples (a[i], a[j], a[k]) with i < j < k
# whose sum a[i] + a[j] + a[k] is a multiple of 3.
#
# Example:
#   $ get_max_triples 5
#   1
#
#   Explanation:
#   a = (1 3 7 13 21)
#   The only valid triple is (1, 7, 13).
get_max_triples() {
  local -i n=$1
  # a[i] % 3 is 0 when i % 3 == 2, and 1 otherwise, so a valid triple
  # takes its three items from the same residue class.
  local -i zeros=$(( (n + 1) / 3 ))
  local -i ones=$(( n - zeros ))
  echo "$(( $(_choose3 "$zeros") + $(_choose3 "$ones") ))"
}
