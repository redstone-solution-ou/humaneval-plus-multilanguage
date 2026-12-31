package Solution;

use strict;
use warnings;

# strange_sort_list($list)
#
# Given a reference to an array of integers, return a reference to a new array
# with the same integers in strange order.
#
# Strange sorting is when you start with the minimum value, then take the
# maximum of the remaining integers, then the minimum, and so on.
#
# Examples:
#   strange_sort_list([1, 2, 3, 4])    # returns [1, 4, 2, 3]
#   strange_sort_list([5, 5, 5, 5])    # returns [5, 5, 5, 5]
#   strange_sort_list([])              # returns []
sub strange_sort_list {
    my ($list) = @_;
    my @sorted = sort { $a <=> $b } @$list;
    my @result;
    my $take_min = 1;
    while (@sorted) {
        push @result, $take_min ? shift @sorted : pop @sorted;
        $take_min = !$take_min;
    }
    return \@result;
}

1;
