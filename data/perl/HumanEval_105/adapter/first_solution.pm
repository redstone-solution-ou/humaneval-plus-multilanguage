package Solution;

use strict;
use warnings;

# by_length($arr)
#
# Given a reference to an array of integers, keep the integers that are between
# 1 and 9 inclusive, sort them, reverse the resulting array, and then replace
# each digit by its corresponding name from
# "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
# Return a reference to the array of names.
#
# For example:
#   $arr = [2, 1, 1, 4, 5, 8, 2, 3]
#         -> sort    -> [1, 1, 2, 2, 3, 4, 5, 8]
#         -> reverse -> [8, 5, 4, 3, 2, 2, 1, 1]
#   by_length($arr) returns
#     ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]
#
#   If the array is empty, return a reference to an empty array:
#   by_length([]) returns []
#
#   If the array has any strange number, ignore it:
#   $arr = [1, -1, 55]
#         -> sort    -> [-1, 1, 55]
#         -> reverse -> [55, 1, -1]
#   by_length($arr) returns ["One"]
sub by_length {
    my ($arr) = @_;
    my @names = qw(One Two Three Four Five Six Seven Eight Nine);
    return [
        map  { $names[$_ - 1] }
        sort { $b <=> $a }
        grep { $_ >= 1 && $_ <= 9 } @$arr
    ];
}

1;
