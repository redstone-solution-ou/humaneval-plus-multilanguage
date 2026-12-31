package Solution;

use strict;
use warnings;

# greatest_common_divisor($x, $y)
#
# Returns the greatest common divisor of the two integers $x and $y.
#
#   greatest_common_divisor(3, 5)      # returns 1
#   greatest_common_divisor(25, 15)    # returns 5
sub greatest_common_divisor {
    my ($x, $y) = @_;
    ($x, $y) = (abs($x), abs($y));
    while ($y) {
        ($x, $y) = ($y, $x % $y);
    }
    return $x;
}

1;
