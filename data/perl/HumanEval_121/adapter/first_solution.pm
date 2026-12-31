package Solution;

use strict;
use warnings;

# solution($lst)
#
# Given a reference to a non-empty array of integers, return the sum of all
# of the odd elements that are in even positions (positions start at 0).
#
# Examples:
#
#   solution([5, 8, 7, 1])         # returns 12
#   solution([3, 3, 3, 3, 3])      # returns 9
#   solution([30, 13, 24, 321])    # returns 0
sub solution {
    my ($lst) = @_;
    my $sum = 0;
    for my $i (0 .. $#$lst) {
        next if $i % 2 != 0;
        $sum += $lst->[$i] if $lst->[$i] % 2 != 0;
    }
    return $sum;
}

1;
