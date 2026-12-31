package Solution;

use strict;
use warnings;

use List::Util qw(sum0);

# max_fill($grid, $capacity)
#
# You are given a rectangular grid of wells, as a reference to an array of
# row array references. Each row represents a single well, and each 1 in a
# row represents a single unit of water.
# Each well has a corresponding bucket that can be used to extract water
# from it, and all buckets have the same capacity.
# Your task is to use the buckets to empty the wells.
# Return the number of times you need to lower the buckets.
#
# Example 1:
#     max_fill([[0,0,1,0], [0,1,0,0], [1,1,1,1]], 1)               # returns 6
#
# Example 2:
#     max_fill([[0,0,1,1], [0,0,0,0], [1,1,1,1], [0,1,1,1]], 2)    # returns 5
#
# Example 3:
#     max_fill([[0,0,0], [0,0,0]], 5)                              # returns 0
#
# Constraints:
#     * all wells have the same length
#     * 1 <= number of wells (rows) <= 10^2
#     * 1 <= length of each well <= 10^2
#     * $grid->[$i][$j] is 0 or 1
#     * 1 <= $capacity <= 10
sub max_fill {
    my ($grid, $capacity) = @_;
    my $times = 0;
    for my $well (@$grid) {
        my $water = sum0(@$well);
        # Integer ceiling of $water / $capacity.
        my $padded = $water + $capacity - 1;
        $times += ($padded - $padded % $capacity) / $capacity;
    }
    return $times;
}

1;
