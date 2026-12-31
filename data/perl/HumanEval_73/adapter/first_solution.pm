package Solution;

use strict;
use warnings;

# smallest_change($arr)
#
# Given a reference to an array of integers, return the minimum number of
# elements that need to be changed to make the array palindromic. A palindromic
# array is an array that is read the same backwards and forwards. In one change,
# you can change one element to any other element.
#
# For example:
#   smallest_change([1, 2, 3, 5, 4, 7, 9, 6])  # returns 4
#   smallest_change([1, 2, 3, 4, 3, 2, 2])     # returns 1
#   smallest_change([1, 2, 3, 2, 1])           # returns 0
sub smallest_change {
    my ($arr) = @_;
    my $changes = 0;
    my ($i, $j) = (0, $#$arr);
    while ($i < $j) {
        $changes++ if $arr->[$i] != $arr->[$j];
        $i++;
        $j--;
    }
    return $changes;
}

1;
