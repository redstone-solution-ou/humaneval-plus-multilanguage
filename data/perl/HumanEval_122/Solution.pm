package Solution;

use strict;
use warnings;

# add_elements($arr, $k)
#
# Given a reference to a non-empty array of integers $arr and an integer $k,
# return the sum of the elements with at most two digits from the first $k
# elements of @$arr. A minus sign does not count as a digit.
#
# Example:
#
#     add_elements([111, 21, 3, 4000, 5, 6, 7, 8, 9], 4)    # 24 (sum of 21 + 3)
#
# Constraints:
#     1. 1 <= scalar(@$arr) <= 100
#     2. 1 <= $k <= scalar(@$arr)
sub add_elements {
    my ($arr, $k) = @_;
    my $sum = 0;
    for my $i (0 .. $k - 1) {
        last if $i > $#$arr;
        my $x = $arr->[$i];
        $sum += $x if abs($x) <= 99;
    }
    return $sum;
}

1;
