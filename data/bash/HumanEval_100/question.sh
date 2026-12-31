#!/usr/bin/env bash

# Usage: make_a_pile N
#
# Given a positive integer N, you have to make a pile of N levels of stones.
# The first level has N stones.
# The number of stones in the next level is:
#   - the next odd number if N is odd.
#   - the next even number if N is even.
# Write the number of stones in each level to stdout, one number per line,
# from the first level to the last: line i is the number of stones in level i.
#
# Examples:
#   $ make_a_pile 3
#   3
#   5
#   7
make_a_pile() {
  echo "not implemented" >&2; return 1
}
