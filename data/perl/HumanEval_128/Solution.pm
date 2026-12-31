package Solution;

use strict;
use warnings;

# prod_signs($arr)
#
# Given a reference to an array of integers, returns the sum of the
# magnitudes of the integers multiplied by the product of the signs of
# all the numbers in the array, where each sign is 1, -1 or 0.
# Returns undef if the array is empty.
#
# Examples:
#   prod_signs([1, 2, 2, -4])   # -9
#   prod_signs([0, 1])          # 0
#   prod_signs([])              # undef
sub prod_signs {
    my ($arr) = @_;
    return undef unless @$arr;

    my $sum  = 0;
    my $sign = 1;
    for my $n (@$arr) {
        $sum  += abs $n;
        $sign *= $n <=> 0;
    }
    return $sum * $sign;
}

1;
