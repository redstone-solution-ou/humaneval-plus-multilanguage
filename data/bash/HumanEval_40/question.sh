# Usage: triples_sum_to_zero [INTEGER...]
#
# Takes a list of integers, one per argument (possibly none).
# Returns 0 (true) if there are three elements at distinct positions in the
# list that sum to zero, and 1 (false) otherwise. Prints nothing.
#
# Examples:
#   $ triples_sum_to_zero 1 3 5 0 && echo true || echo false
#   false
#   $ triples_sum_to_zero 1 3 -2 1 && echo true || echo false
#   true
#   $ triples_sum_to_zero 1 2 3 7 && echo true || echo false
#   false
#   $ triples_sum_to_zero 2 4 -5 3 9 7 && echo true || echo false
#   true
#   $ triples_sum_to_zero 1 && echo true || echo false
#   false
triples_sum_to_zero() {
  echo "not implemented" >&2; return 1
}
