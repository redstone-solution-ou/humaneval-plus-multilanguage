package Solution;

use strict;
use warnings;

# generate_integers($x, $y)
#
# Given two positive integers $x and $y, return a reference to an array of
# the even digits between $x and $y (inclusive), in ascending order.
#
# For example:
#   generate_integers(2, 8)    # => [2, 4, 6, 8]
#   generate_integers(8, 2)    # => [2, 4, 6, 8]
#   generate_integers(10, 14)  # => []
sub generate_integers {
    my ($x, $y) = @_;
    my ($low, $high) = $x <= $y ? ($x, $y) : ($y, $x);
    return [grep { $_ >= $low && $_ <= $high } (2, 4, 6, 8)];
}

1;
