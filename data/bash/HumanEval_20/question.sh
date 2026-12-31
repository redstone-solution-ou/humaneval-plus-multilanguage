#!/usr/bin/env bash

# Usage: find_closest_elements NUMBER NUMBER [NUMBER...]
#
# From the supplied decimal numbers (at least two), select the two that are the
# closest to each other and print them on one line, separated by a space, in
# order (smaller number, then larger number).
# If several pairs are equally close, the pair that comes first in the order of
# the arguments is selected: (1st, 2nd), (1st, 3rd), ..., (2nd, 3rd), ...
# Differences are compared as double-precision values.
#
# Examples:
#   $ find_closest_elements 1.0 2.0 3.0 4.0 5.0 2.2
#   2.0 2.2
#   $ find_closest_elements 1.0 2.0 3.0 4.0 5.0 2.0
#   2.0 2.0
find_closest_elements() {
  echo "not implemented" >&2; return 1
}
