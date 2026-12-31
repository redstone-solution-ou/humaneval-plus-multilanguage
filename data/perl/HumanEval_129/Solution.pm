package Solution;

use strict;
use warnings;

# min_path($grid, $k)
#
# Given a grid with N rows and N columns (N >= 2) and a positive integer $k,
# each cell of the grid contains a value. Every integer in the range
# [1, N * N] inclusive appears exactly once on the cells of the grid.
# The grid is a reference to an array of rows, and each row is a reference
# to an array of integers.
#
# You have to find the minimum path of length $k in the grid. You can start
# from any cell, and in each step you can move to any of the neighbor cells,
# in other words, you can go to cells which share an edge with your current
# cell.
# Please note that a path of length $k means visiting exactly $k cells (not
# necessarily distinct).
# You CANNOT go off the grid.
# A path A (of length $k) is considered less than a path B (of length $k) if
# after making the ordered lists of the values on the cells that A and B go
# through (let's call them lst_A and lst_B), lst_A is lexicographically less
# than lst_B, in other words, there exists an integer index i (1 <= i <= $k)
# such that lst_A[i] < lst_B[i] and for any j (1 <= j < i) we have
# lst_A[j] == lst_B[j].
# It is guaranteed that the answer is unique.
# Return a reference to an array of the values on the cells that the minimum
# path goes through, in order.
#
# Examples:
#
#   min_path([[1, 2, 3], [4, 5, 6], [7, 8, 9]], 3)   # returns [1, 2, 1]
#   min_path([[5, 9, 3], [4, 1, 6], [7, 8, 2]], 1)   # returns [1]
sub min_path {
    my ($grid, $k) = @_;
    my $n = scalar @$grid;

    # The minimum path starts at 1, then alternates between the smallest
    # neighbor of 1 and 1 itself.
    my ($row, $col);
    for my $r (0 .. $n - 1) {
        for my $c (0 .. $n - 1) {
            ($row, $col) = ($r, $c) if $grid->[$r][$c] == 1;
        }
    }

    my $smallest;
    for my $step ([-1, 0], [1, 0], [0, -1], [0, 1]) {
        my ($r, $c) = ($row + $step->[0], $col + $step->[1]);
        next if $r < 0 || $r >= $n || $c < 0 || $c >= $n;
        my $value = $grid->[$r][$c];
        $smallest = $value if !defined $smallest || $value < $smallest;
    }

    return [map { $_ % 2 == 0 ? 1 : $smallest } 0 .. $k - 1];
}

1;
