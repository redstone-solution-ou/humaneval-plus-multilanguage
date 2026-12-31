package Solution;

use strict;
use warnings;

# median($numbers)
#
# Returns the median of the numbers in the non-empty array reference $numbers.
# The numbers can be in any order. When their count is even, the median is the
# mean of the two middle values.
#
#   median([3, 1, 2, 4, 5])             # returns 3
#   median([-10, 4, 6, 1000, 10, 20])   # returns 8
sub median {
    my ($numbers) = @_;
    my @sorted = sort { $a <=> $b } @$numbers;
    my $mid = int(@sorted / 2);
    return $sorted[$mid] if @sorted % 2;
    return ($sorted[$mid - 1] + $sorted[$mid]) / 2;
}

1;
