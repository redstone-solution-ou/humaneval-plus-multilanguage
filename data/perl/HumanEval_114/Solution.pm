package Solution;

use strict;
use warnings;

# min_sub_array_sum($nums)
#
# Given a reference to an array of integers $nums, find the minimum sum of any
# non-empty sub-array (contiguous run of elements) of @$nums, and return it.
#
# Examples:
#
#   min_sub_array_sum([2, 3, 4, 1, 2, 4])  # returns 1
#   min_sub_array_sum([-1, -2, -3])        # returns -6
sub min_sub_array_sum {
    my ($nums) = @_;
    my ($first, @rest) = @$nums;
    my $current = $first;    # minimum sum of a sub-array ending here
    my $best    = $first;
    for my $n (@rest) {
        $current = $current < 0 ? $current + $n : $n;
        $best    = $current if $current < $best;
    }
    return $best;
}

1;
