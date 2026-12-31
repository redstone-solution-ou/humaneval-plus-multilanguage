package Solution;

use strict;
use warnings;

# sort_even($list)
#
# Takes a reference to an array of numbers and returns a reference to a new
# array that is identical to @$list at the odd indices, while its values at
# the even indices are the values of the even indices of @$list, but sorted
# in ascending numeric order. Indices start at 0.
#
#   sort_even([1, 2, 3])       # [1, 2, 3]
#   sort_even([5, 6, 3, 4])    # [3, 6, 5, 4]
sub sort_even {
    my ($list) = @_;
    my @result = @$list;
    my @even   = grep { $_ % 2 == 0 } 0 .. $#result;
    @result[@even] = sort { $a <=> $b } @result[@even];
    return \@result;
}

1;
