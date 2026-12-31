# Usage: pluck [NODE...]
#
# The arguments are the nodes of a branch of a tree: non-negative integers,
# one per word. Pluck one of the nodes and print it.
#
# The plucked node is the node with the smallest even value. If several nodes
# have the same smallest even value, pluck the one with the smallest index.
# Indices start at 0.
#
# Writes to stdout one line with the value of the plucked node and its index,
# separated by one space: "SMALLEST_VALUE INDEX".
# If there are no even values, or no arguments are given, prints nothing.
#
# Example 1:
#   $ pluck 4 2 3
#   2 1
#   Explanation: 2 is the smallest even value, and its smallest index is 1.
#
# Example 2:
#   $ pluck 1 2 3
#   2 1
#   Explanation: 2 is the smallest even value, and its smallest index is 1.
#
# Example 3:
#   $ pluck
#   (prints nothing)
#
# Example 4:
#   $ pluck 5 0 3 0 4 2
#   0 1
#   Explanation: 0 is the smallest even value. There are two zeros, so we
#   choose the first zero, which has the smallest index.
#
# Constraints:
#   * 0 <= number of nodes <= 10000
#   * 0 <= NODE
pluck() {
  local node best='' best_index=-1 i=0
  for node in "$@"; do
    if (( node % 2 == 0 && (best_index < 0 || node < best) )); then
      best=$node
      best_index=$i
    fi
    i=$((i + 1))
  done
  if (( best_index >= 0 )); then
    printf '%s %s\n' "$best" "$best_index"
  fi
}
