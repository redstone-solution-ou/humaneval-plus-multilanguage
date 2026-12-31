package Solution;

use strict;
use warnings;

# pluck($arr)
#
# Given a reference to an array that represents a branch of a tree with
# non-negative integer nodes, pluck one of the nodes and return it.
#
# The plucked node should be the node with the smallest even value.
# If several nodes have the same smallest even value, pluck the one with
# the smallest index.
#
# Return the plucked node as an array reference, [$smallest_value, $index],
# where the index is 0-based. If there are no even values or the given array
# is empty, return a reference to an empty array, []. 
#
# Example 1:
#     pluck([4, 2, 3])            # returns [2, 1]
#     2 is the smallest even value, and it is at index 1.
#
# Example 2:
#     pluck([1, 2, 3])            # returns [2, 1]
#     2 is the smallest even value, and it is at index 1.
#
# Example 3:
#     pluck([])                   # returns []
#
# Example 4:
#     pluck([5, 0, 3, 0, 4, 2])   # returns [0, 1]
#     0 is the smallest even value, but there are two zeros, so we choose
#     the first zero, which has the smallest index.
#
# Constraints:
#     * 0 <= number of nodes <= 10000
#     * 0 <= value of each node
sub pluck {
    my ($arr) = @_;
    my $best;
    for my $i (0 .. $#$arr) {
        next if $arr->[$i] % 2;
        $best = $i if !defined $best || $arr->[$i] < $arr->[$best];
    }
    return defined $best ? [$arr->[$best], $best] : [];
}

1;
