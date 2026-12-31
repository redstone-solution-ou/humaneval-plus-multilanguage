#!/usr/bin/env bash

# Usage: mean_absolute_deviation NUMBER...
#
# For the given input numbers (one or more decimal numbers, one per argument),
# calculate the Mean Absolute Deviation around the mean of this dataset, and
# write it to stdout.
# Mean Absolute Deviation is the average absolute difference between each
# element and a centerpoint (the mean in this case):
#   MAD = average | x - x_mean |
#
# The numbers are double-precision values and can be written with an exponent
# (for example 1e-05). The result is compared as a number, with a tolerance of
# about 1e-6, so print it with enough digits.
#
# Example:
#   $ mean_absolute_deviation 1.0 2.0 3.0 4.0
#   1
mean_absolute_deviation() {
  gawk -- 'BEGIN {
    n = ARGC - 1
    if (n < 1) exit 1
    for (i = 1; i <= n; i++) sum += ARGV[i]
    mean = sum / n
    for (i = 1; i <= n; i++) {
      d = ARGV[i] - mean
      total += (d < 0 ? -d : d)
    }
    printf "%.17g\n", total / n
  }' "$@"
}
