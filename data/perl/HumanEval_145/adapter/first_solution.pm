package Solution;

use strict;
use warnings;

use List::Util qw(sum0);

# Sum of the decimal digits of an integer, where the leading digit of a
# negative number counts as negative.
sub _digit_sum {
    my ($n) = @_;
    my @digits = "$n" =~ /[0-9]/g;
    $digits[0] = -$digits[0] if $n < 0;
    return sum0(@digits);
}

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
    my @sums  = map { _digit_sum($_) } @$nums;
    my @order = sort { $sums[$a] <=> $sums[$b] || $a <=> $b } 0 .. $#sums;
    return [ map { $nums->[$_] } @order ];
}

1;
