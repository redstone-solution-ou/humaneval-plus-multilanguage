package Solution;

use strict;
use warnings;

# get_positive($numbers)
#
# Takes a reference to an array of numbers and returns a reference to a new
# array with only the positive numbers, in their original order.
#
#   get_positive([-1, 2, -4, 5, 6]);
#   # returns [2, 5, 6]
#
#   get_positive([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10]);
#   # returns [5, 3, 2, 3, 9, 123, 1]
sub get_positive {
    my ($numbers) = @_;
    return [ grep { $_ > 0 } @$numbers ];
}

1;
