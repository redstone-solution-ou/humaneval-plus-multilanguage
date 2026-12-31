package Solution;

use strict;
use warnings;

# triples_sum_to_zero($numbers)
#
# Takes a reference to an array of integers. Returns true if there are three
# distinct elements in the array (elements at three different positions; their
# values may be equal) that sum to zero, and false otherwise.
#
# Examples:
#
#   triples_sum_to_zero([1, 3, 5, 0])          # false
#   triples_sum_to_zero([1, 3, -2, 1])         # true
#   triples_sum_to_zero([1, 2, 3, 7])          # false
#   triples_sum_to_zero([2, 4, -5, 3, 9, 7])   # true
#   triples_sum_to_zero([1])                   # false
sub triples_sum_to_zero {
    my ($numbers) = @_;
    my $last = $#$numbers;
    for my $i (0 .. $last - 2) {
        for my $j ($i + 1 .. $last - 1) {
            for my $k ($j + 1 .. $last) {
                return !!1
                    if $numbers->[$i] + $numbers->[$j] + $numbers->[$k] == 0;
            }
        }
    }
    return !!0;
}

1;
