package Solution;

use strict;
use warnings;
use feature 'signatures';

# add($lst)
#
# Given a reference to a non-empty array of integers, returns the sum of the
# even elements that are at odd indices (indices start at 0).
#
# Examples:
#
#     add([4, 2, 6, 7])    # returns 2
#
sub add ($lst) {
    my $sum = 0;
    for my $i (0 .. $#$lst) {
        next if $i % 2 == 0;
        $sum += $lst->[$i] if $lst->[$i] % 2 == 0;
    }
    return $sum;
}

1;
