package Solution;

use strict;
use warnings;

# intersperse($numbers, $delimiter)
#
# Insert the number $delimiter between every two consecutive elements of
# the array referenced by $numbers. Returns a reference to a new array.
#
#   intersperse([], 4)         # returns []
#   intersperse([1, 2, 3], 4)  # returns [1, 4, 2, 4, 3]
sub intersperse {
    my ($numbers, $delimiter) = @_;
    my @result;
    for my $i (0 .. $#$numbers) {
        push @result, $delimiter if $i > 0;
        push @result, $numbers->[$i];
    }
    return \@result;
}

1;
