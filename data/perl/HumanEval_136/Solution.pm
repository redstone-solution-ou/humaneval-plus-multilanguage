package Solution;

use strict;
use warnings;

use List::Util qw(max min);

# largest_smallest_integers($lst)
#
# Takes a reference to an array of integers and returns a reference to a
# two-element array [$a, $b], where $a is the largest of the negative
# integers and $b is the smallest of the positive integers in the array.
# If there are no negative or no positive integers, the corresponding
# element is undef.
#
# Examples:
#   largest_smallest_integers([2, 4, 1, 3, 5, 7])   # returns [undef, 1]
#   largest_smallest_integers([])                   # returns [undef, undef]
#   largest_smallest_integers([0])                  # returns [undef, undef]
sub largest_smallest_integers {
    my ($lst) = @_;

    # max and min return undef for an empty list.
    my $largest_negative  = max(grep { $_ < 0 } @$lst);
    my $smallest_positive = min(grep { $_ > 0 } @$lst);

    return [$largest_negative, $smallest_positive];
}

1;
