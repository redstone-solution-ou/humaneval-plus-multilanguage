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
  gawk -- 'BEGIN {
    found = 0
    for (i = 1; i < ARGC; i++) {
      for (j = i + 1; j < ARGC; j++) {
        d = (ARGV[i] + 0) - (ARGV[j] + 0)
        if (d < 0) d = -d
        if (!found || d < best) {
          found = 1
          best = d
          a = ARGV[i]
          b = ARGV[j]
        }
      }
    }
    if (!found) exit 1
    if (a + 0 <= b + 0) print a, b
    else print b, a
  }' "$@"
}
