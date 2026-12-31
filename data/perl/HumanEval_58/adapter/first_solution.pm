package Solution;

use strict;
use warnings;

# common($l1, $l2)
#
# Takes two array references of integers. Returns a reference to an array of
# the unique elements that occur in both lists, sorted in ascending numeric
# order.
#
#   common([1, 4, 3, 34, 653, 2, 5], [5, 7, 1, 5, 9, 653, 121])
#   # returns [1, 5, 653]
#
#   common([5, 3, 2, 8], [3, 2])
#   # returns [2, 3]
sub common {
    my ($l1, $l2) = @_;
    my %in_l2 = map { $_ => 1 } @$l2;
    my %seen;
    my @shared = grep { $in_l2{$_} && !$seen{$_}++ } @$l1;
    return [ sort { $a <=> $b } @shared ];
}

1;
