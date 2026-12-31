package Solution;

use strict;
use warnings;

# move_one_ball($arr)
#
# Takes a reference to an array of N integers in random order. Determines
# whether the array can be sorted in non-decreasing order by performing the
# following operation on it any number of times (including zero):
#
#     Right shift: move every element of the array by one position to the
#     right. The last element moves to the start of the array, i.e. index 0.
#
# Returns a true value if the sorted array can be obtained this way, and a
# false value otherwise. Returns true for an empty array.
#
# Note: the elements of the array are guaranteed to be unique.
#
# Examples:
#
#     move_one_ball([3, 4, 5, 1, 2])    # true
#         Two right shifts put the array in non-decreasing order.
#
#     move_one_ball([3, 5, 4, 1, 2])    # false
#         No number of right shifts puts the array in non-decreasing order.
sub move_one_ball {
    my ($arr) = @_;

    # A rotation of a sorted array has at most one descent when it is read
    # as a circle. For $i == 0, index -1 is the last element.
    my $descents = 0;
    for my $i (0 .. $#$arr) {
        $descents++ if $arr->[$i - 1] > $arr->[$i];
    }
    return $descents <= 1;
}

1;
