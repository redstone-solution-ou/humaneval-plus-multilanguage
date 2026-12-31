#!/usr/bin/env bash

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
  echo "not implemented" >&2; return 1
}
