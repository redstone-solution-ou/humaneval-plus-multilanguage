#!/usr/bin/env bash

# Print the sum and the product of all the given integers.
#
# Usage: sum_product [INTEGER...]
#
# Arguments: the integers of the list, one per word (possibly none).
# Output:    one line on stdout, "SUM PRODUCT", separated by a single space.
#
# The empty sum is 0 and the empty product is 1. The sum and the product
# fit in 64-bit signed integers.
#
# Examples:
#   $ sum_product
#   0 1
#   $ sum_product 1 2 3 4
#   10 24
sum_product() {
  echo "not implemented" >&2; return 1
}
