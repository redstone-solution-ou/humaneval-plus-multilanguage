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
    die "not implemented\n";
}

1;
