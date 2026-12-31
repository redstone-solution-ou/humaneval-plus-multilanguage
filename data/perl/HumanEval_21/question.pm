package Solution;

use strict;
use warnings;

# rescale_to_unit(\@numbers)
#
# Given a reference to an array of numbers (of at least two elements), apply a
# linear transform to that list, such that the smallest number will become 0
# and the largest will become 1. Returns a reference to a new array.
#
#   rescale_to_unit([1.0, 2.0, 3.0, 4.0, 5.0])
#   # => [0.0, 0.25, 0.5, 0.75, 1.0]
sub rescale_to_unit {
    my ($numbers) = @_;
    die "not implemented\n";
}

1;
