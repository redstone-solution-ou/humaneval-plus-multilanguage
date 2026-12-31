#!/usr/bin/env bash

# Print the area of a triangle, given the length of a side and the height
# on that side.
#
# Usage: triangle_area A H
#   A  length of the side, a floating-point number
#   H  height on that side, a floating-point number
#
# Both numbers may have a fraction or an exponent (5, 10.5, 1e-05).
# Writes the area to stdout as a double-precision number.
#
# Example:
#   $ triangle_area 5 3
#   7.5
triangle_area() {
  gawk -v a="$1" -v h="$2" 'BEGIN { printf "%.17g\n", a * h / 2 }'
}
