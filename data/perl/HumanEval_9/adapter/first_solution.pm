package Solution;

use strict;
use warnings;

# rolling_max($numbers)
#
# Given a reference to an array of integers, return a reference to an array
# of the same length, in which each element is the maximum of the elements of
# the input from the start up to and including that position.
#
#   rolling_max([1, 2, 3, 2, 3, 4, 2])    # returns [1, 2, 3, 3, 3, 4, 4]
sub rolling_max {
    my ($numbers) = @_;
    my @result;
    my $max;
    for my $n (@$numbers) {
        $max = $n if !defined $max || $n > $max;
        push @result, $max;
    }
    return \@result;
}

1;
