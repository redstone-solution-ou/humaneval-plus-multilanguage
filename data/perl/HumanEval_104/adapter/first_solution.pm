package Solution;

use strict;
use warnings;
use feature 'signatures';

# unique_digits($x)
#
# Given a reference to an array of positive integers $x, return a reference
# to a sorted array of all elements that don't have any even digit.
#
# Note: the returned array should be sorted in increasing order.
#
# For example:
#
#   unique_digits([15, 33, 1422, 1])      # returns [1, 15, 33]
#   unique_digits([152, 323, 1422, 10])   # returns []
#
sub unique_digits ($x) {
    return [ sort { $a <=> $b } grep { !/[02468]/ } @$x ];
}

1;
