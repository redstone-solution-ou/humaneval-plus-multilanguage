package Solution;

use strict;
use warnings;

# pairs_sum_to_zero($numbers)
#
# Takes a reference to an array of integers.
# Returns true if there are two distinct elements in the array (elements at
# two different positions) that sum to zero, and false otherwise.
#
#   pairs_sum_to_zero([1, 3, 5, 0])            # false
#   pairs_sum_to_zero([1, 3, -2, 1])           # false
#   pairs_sum_to_zero([1, 2, 3, 7])            # false
#   pairs_sum_to_zero([2, 4, -5, 3, 5, 7])     # true
#   pairs_sum_to_zero([1])                     # false
sub pairs_sum_to_zero {
    my ($numbers) = @_;
    my %seen;
    for my $n (@$numbers) {
        return !!1 if exists $seen{ 0 - $n };
        $seen{$n} = 1;
    }
    return !!0;
}

1;
