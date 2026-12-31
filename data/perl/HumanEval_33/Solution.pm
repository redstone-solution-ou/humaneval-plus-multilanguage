package Solution;

use strict;
use warnings;

# sort_third($l)
#
# Takes a reference to an array of numbers $l and returns a reference to a new
# array that is identical to @$l at the (zero-based) indices that are not
# divisible by three, while its values at the indices that are divisible by
# three are equal to the values at the corresponding indices of @$l, but sorted
# in ascending numeric order.
#
#   sort_third([1, 2, 3])                # returns [1, 2, 3]
#   sort_third([5, 6, 3, 4, 8, 9, 2])    # returns [2, 6, 3, 4, 8, 9, 5]
sub sort_third {
    my ($l) = @_;
    my @result = @$l;
    my @thirds = grep { $_ % 3 == 0 } 0 .. $#result;
    @result[@thirds] = sort { $a <=> $b } @result[@thirds];
    return \@result;
}

1;
