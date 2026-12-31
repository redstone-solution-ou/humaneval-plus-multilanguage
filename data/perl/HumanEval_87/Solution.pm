package Solution;

use strict;
use warnings;

# get_row($lst, $x)
#
# You are given two-dimensional data as a reference to an array of array
# references. It is similar to a matrix, but unlike in a matrix, each row
# may contain a different number of columns.
#
# Given $lst and an integer $x, find all the integers equal to $x in the
# data, and return a reference to an array of coordinates,
# [[$row1, $col1], [$row2, $col2], ...], where each coordinate is a
# two-element array reference [row, column], with indices starting at 0.
#
# Sort the coordinates by row in ascending order. Within the same row,
# sort the coordinates by column in descending order.
#
# Examples:
#
#   get_row([
#       [1, 2, 3, 4, 5, 6],
#       [1, 2, 3, 4, 1, 6],
#       [1, 2, 3, 4, 5, 1],
#   ], 1);                               # [[0, 0], [1, 4], [1, 0], [2, 5], [2, 0]]
#   get_row([], 1);                      # []
#   get_row([[], [1], [1, 2, 3]], 3);    # [[2, 2]]
sub get_row {
    my ($lst, $x) = @_;
    my @coords;
    for my $i (0 .. $#$lst) {
        my $row = $lst->[$i];
        for my $j (reverse 0 .. $#$row) {
            push @coords, [$i, $j] if $row->[$j] == $x;
        }
    }
    return \@coords;
}

1;
