#!/usr/bin/env bash

# Usage: triangle_area A B C
#
# Given the lengths A, B and C of the three sides of a triangle (integers or
# decimal numbers), print to stdout the area of the triangle rounded to
# 2 decimal places if the three sides form a valid triangle.
# Otherwise print -1.
# Three sides make a valid triangle when the sum of any two sides is greater
# than the third side.
#
# Examples:
#   triangle_area 3 4 5     # prints 6.00
#   triangle_area 1 2 10    # prints -1
triangle_area() {
  gawk -v a="$1" -v b="$2" -v c="$3" 'BEGIN {
    a += 0; b += 0; c += 0
    if (a + b <= c || a + c <= b || b + c <= a) {
      print -1
      exit
    }
    # Heron formula
    s = (a + b + c) / 2
    p = s * (s - a) * (s - b) * (s - c)
    if (p < 0) p = 0
    printf "%.2f\n", sqrt(p)
  }'
}
