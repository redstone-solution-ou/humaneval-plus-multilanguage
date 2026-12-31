#!/usr/bin/env bash

# Given a list of numbers (at least two, not all equal), apply a linear
# transform to that list, such that the smallest number becomes 0 and the
# largest becomes 1.
#
# Usage: rescale_to_unit NUMBER NUMBER...
#
# Arguments: the numbers, one per word. They are floating-point numbers, and
#            may be negative or in scientific notation (for example 5e-09).
# Output:    the rescaled numbers on stdout, one per line, in the order of the
#            arguments, with double precision. The format of a number is free:
#            0.5, .5 and 5e-1 are the same result.
#
# Example:
#   $ rescale_to_unit 1.0 2.0 3.0 4.0 5.0
#   0
#   0.25
#   0.5
#   0.75
#   1
rescale_to_unit() {
  printf '%s\n' "$@" | gawk '
    {
      x[NR] = $1 + 0
      if (NR == 1 || x[NR] < min) min = x[NR]
      if (NR == 1 || x[NR] > max) max = x[NR]
    }
    END {
      for (i = 1; i <= NR; i++)
        printf "%.17g\n", (x[i] - min) / (max - min)
    }'
}
