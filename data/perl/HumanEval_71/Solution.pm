package Solution;

use strict;
use warnings;

# triangle_area($x, $y, $z)
#
# Given the lengths of the three sides of a triangle, return the area of
# the triangle as a number rounded to 2 decimal places if the three sides
# form a valid triangle. Otherwise return -1.
#
# Three sides make a valid triangle when the sum of any two sides is
# greater than the third side.
#
# Examples:
#   triangle_area(3, 4, 5)     # 6.00
#   triangle_area(1, 2, 10)    # -1
sub triangle_area {
    my ($x, $y, $z) = @_;

    return -1 if $x + $y <= $z || $x + $z <= $y || $y + $z <= $x;

    # Heron's formula
    my $s    = ($x + $y + $z) / 2;
    my $area = sqrt($s * ($s - $x) * ($s - $y) * ($s - $z));

    return 0 + sprintf('%.2f', $area);
}

1;
