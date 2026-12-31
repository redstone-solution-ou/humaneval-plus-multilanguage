package Solution;

use v5.40;
use strict;
use warnings;

# make_a_pile($n)
#
# Given a positive integer $n, you have to make a pile of $n levels of stones.
# The first level has $n stones.
# The number of stones in the next level is:
#     - the next odd number if $n is odd.
#     - the next even number if $n is even.
# Return an array reference with the number of stones in each level, where the
# element at index $i is the number of stones in level $i + 1.
#
# Examples:
#     make_a_pile(3)    # [3, 5, 7]
sub make_a_pile ($n) {
    return [ map { $n + 2 * $_ } 0 .. $n - 1 ];
}

1;
