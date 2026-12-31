package Solution;

use strict;
use warnings;

# below_threshold($numbers, $threshold)
#
# Returns true if all numbers in the array referenced by $numbers are below
# $threshold, and false otherwise.
#
#   below_threshold([1, 2, 4, 10], 100)   # true
#   below_threshold([1, 20, 4, 10], 5)    # false
sub below_threshold {
    my ($numbers, $threshold) = @_;
    for my $number (@$numbers) {
        return !!0 if $number >= $threshold;
    }
    return !!1;
}

1;
