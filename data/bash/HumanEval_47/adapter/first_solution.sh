#!/usr/bin/env bash

# Usage: median NUM...
#
# Print the median of the given numbers to stdout.
#
# The arguments are one or more integers or decimal numbers, in any order.
# With an even count, the median is the mean of the two middle values.
# The result is printed as a plain number.
#
# Examples:
#   $ median 3 1 2 4 5
#   3
#   $ median -10 4 6 1000 10 20
#   8
median() {
  printf '%s\n' "$@" | sort -g | gawk '
    { a[NR] = $1 + 0 }
    END {
      mid = int((NR + 1) / 2)
      if (NR % 2)
        result = a[mid]
      else
        result = (a[mid] + a[mid + 1]) / 2
      printf "%.17g\n", result
    }'
}
