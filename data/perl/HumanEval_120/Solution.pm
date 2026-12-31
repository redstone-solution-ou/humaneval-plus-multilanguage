package Solution;

use strict;
use warnings;
use feature 'signatures';

# maximum($arr, $k)
#
# Given a reference to an array $arr of integers and a non-negative integer
# $k, return a reference to an array of length $k with the $k largest numbers
# of @$arr, sorted in ascending order.
#
# Example 1:
#
#     maximum([-3, -4, 5], 3)                # returns [-4, -3, 5]
#
# Example 2:
#
#     maximum([4, -4, 4], 2)                 # returns [4, 4]
#
# Example 3:
#
#     maximum([-3, 2, 1, 2, -1, -2, 1], 1)   # returns [2]
#
# Notes:
#     1. The length of the array is in the range 1 to 1000.
#     2. The elements of the array are in the range -1000 to 1000.
#     3. 0 <= $k <= scalar(@$arr)
sub maximum ($arr, $k) {
    my @sorted = sort { $a <=> $b } @$arr;
    return [ @sorted[ @sorted - $k .. $#sorted ] ];
}

1;
