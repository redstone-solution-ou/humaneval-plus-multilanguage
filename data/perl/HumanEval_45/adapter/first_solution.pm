package Solution;

use strict;
use warnings;

# triangle_area($base, $height)
#
# Given the length of a side of a triangle and the height on that side,
# return the area of the triangle.
#
#   triangle_area(5, 3)    # returns 7.5
#
sub triangle_area {
    my ($base, $height) = @_;
    return $base * $height / 2;
}

1;
