package Solution;

use strict;
use warnings;

# can_arrange($arr)
#
# Takes a reference to an array of numbers and returns the largest index of
# an element which is not greater than or equal to the element immediately
# preceding it. If no such element exists, returns -1. The given array will
# not contain duplicate values.
#
# Examples:
#   can_arrange([1, 2, 4, 3, 5])   # returns 3
#   can_arrange([1, 2, 3])         # returns -1
sub can_arrange {
    my ($arr) = @_;
    for my $i (reverse 1 .. $#$arr) {
        return $i if $arr->[$i] < $arr->[$i - 1];
    }
    return -1;
}

1;
