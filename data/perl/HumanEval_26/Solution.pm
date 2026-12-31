package Solution;

use strict;
use warnings;

# remove_duplicates($numbers)
#
# Given a reference to an array of integers, remove all elements that occur
# more than once. Keep the order of the elements left the same as in the input.
# Returns a reference to an array.
#
#   remove_duplicates([1, 2, 3, 2, 4])    # returns [1, 3, 4]
sub remove_duplicates {
    my ($numbers) = @_;
    my %count;
    $count{$_}++ for @$numbers;
    return [ grep { $count{$_} == 1 } @$numbers ];
}

1;
