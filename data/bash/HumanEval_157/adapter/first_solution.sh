#!/usr/bin/env bash

# Usage: right_angle_triangle A B C
#
# Given the lengths A, B and C of the three sides of a triangle, succeed if the
# three sides form a right-angled triangle, and fail otherwise.
# A right-angled triangle is a triangle in which one angle is a right angle,
# or 90 degrees. Any of the three sides can be the longest one.
#
# Arguments:
#   A, B, C  positive numbers, integers or decimals (for example 3, 3.0 or
#            26.117120159873124), taken as double-precision values
#
# Exit status:
#   0 if the triangle is right-angled, 1 if it is not. Prints nothing.
#
# Examples:
#   right_angle_triangle 3 4 5    # exit status 0 (true)
#   right_angle_triangle 1 2 3    # exit status 1 (false)
right_angle_triangle() {
  gawk -v a="$1" -v b="$2" -v c="$3" 'BEGIN {
    a2 = a * a
    b2 = b * b
    c2 = c * c
    right = (a2 + b2 == c2) || (a2 + c2 == b2) || (b2 + c2 == a2)
    exit(right ? 0 : 1)
  }'
}
