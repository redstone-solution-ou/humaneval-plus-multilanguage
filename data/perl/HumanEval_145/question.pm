package Solution;

use strict;
use warnings;

# order_by_points($nums)
#
# Takes a reference to an array of integers and returns a reference to a new
# array with the same integers, sorted in ascending order according to the sum
# of their digits.
#
# The leading digit of a negative number carries the minus sign: the digits of
# -12 are -1 and 2, so their sum is 1.
#
# Note: if there are several items with the same sum of their digits, order
# them based on their index in the original array.
#
# For example:
#
#   order_by_points([1, 11, -1, -11, -12])  # returns [-1, -11, 1, -12, 11]
#   order_by_points([])                     # returns []
#
sub order_by_points {
    my ($nums) = @_;
    die "not implemented\n";
}

1;
