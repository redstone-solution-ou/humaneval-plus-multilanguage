package Solution;

use strict;
use warnings;

# right_angle_triangle($side1, $side2, $side3)
#
# Given the lengths of the three sides of a triangle (numbers, in any order),
# return true if the three sides form a right-angled triangle, and false
# otherwise. The comparison is exact, with no tolerance.
#
# A right-angled triangle is a triangle in which one angle is a right angle,
# that is, 90 degrees.
#
# Examples:
#   right_angle_triangle(3, 4, 5)    # true
#   right_angle_triangle(1, 2, 3)    # false
sub right_angle_triangle {
    my ($side1, $side2, $side3) = @_;
    my ($sq1, $sq2, $sq3) = map { $_ * $_ } $side1, $side2, $side3;
    return $sq1 == $sq2 + $sq3
        || $sq2 == $sq1 + $sq3
        || $sq3 == $sq1 + $sq2;
}

1;
