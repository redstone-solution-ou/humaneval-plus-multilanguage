package Solution;

use strict;
use warnings;
use feature 'signatures';

# search($list)
#
# Takes a reference to a non-empty array of positive integers. Returns the
# greatest integer that is greater than zero and whose frequency is greater
# than or equal to the value of the integer itself. The frequency of an
# integer is the number of times it appears in the array.
# Returns -1 if no such value exists.
#
# Examples:
#   search([4, 1, 2, 2, 3, 1])           # returns 2
#   search([1, 2, 2, 3, 3, 3, 4, 4, 4])  # returns 3
#   search([5, 5, 4, 4, 4])              # returns -1
sub search ($list) {
    my %count;
    $count{$_}++ for @$list;

    my $best = -1;
    for my $value (keys %count) {
        if ($value > 0 && $count{$value} >= $value && $value > $best) {
            $best = $value;
        }
    }
    return $best;
}

1;
