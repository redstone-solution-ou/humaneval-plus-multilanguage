package Solution;

use strict;
use warnings;

# incr_list($numbers)
#
# Takes a reference to an array of numbers and returns a reference to an
# array with each element incremented by 1.
#
#   incr_list([1, 2, 3])
#   # => [2, 3, 4]
#
#   incr_list([5, 3, 5, 2, 3, 3, 9, 0, 123])
#   # => [6, 4, 6, 3, 4, 4, 10, 1, 124]
sub incr_list {
    my ($numbers) = @_;
    return [ map { $_ + 1 } @$numbers ];
}

1;
