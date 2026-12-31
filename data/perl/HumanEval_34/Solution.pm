package Solution;

use strict;
use warnings;

# unique($list)
#
# Takes a reference to an array and returns a reference to a new array that
# holds the distinct elements of $list in ascending order.
#
# The elements are either all numbers (integers and floats may be mixed) or
# all strings. Numbers are compared and sorted numerically. Strings are
# compared and sorted as strings, by code point, even if they look like
# numbers. The input array is not modified.
#
#   unique([5, 3, 5, 2, 3, 3, 9, 0, 123])
#   # returns [0, 2, 3, 5, 9, 123]
#
sub unique {
    my ($list) = @_;
    my $strings = grep { builtin::created_as_string($_) } @$list;
    my @sorted  = $strings
        ? sort { $a cmp $b } @$list
        : sort { $a <=> $b } @$list;

    my @result;
    for my $item (@sorted) {
        if (@result) {
            my $same = $strings
                ? $item eq $result[-1]
                : $item == $result[-1];
            next if $same;
        }
        push @result, $item;
    }
    return \@result;
}

1;
