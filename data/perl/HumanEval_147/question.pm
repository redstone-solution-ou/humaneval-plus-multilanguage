package Solution;

use strict;
use warnings;

# get_max_triples($n)
#
# You are given a positive integer $n. Build an array of integers a of
# length $n where, for each i (1 <= i <= $n), a[i] = i * i - i + 1.
#
# Return the number of triples (a[i], a[j], a[k]) of a, where i < j < k,
# such that a[i] + a[j] + a[k] is a multiple of 3.
#
# Example:
#
#     get_max_triples(5);    # returns 1
#
#     Explanation:
#     a = (1, 3, 7, 13, 21)
#     The only valid triple is (1, 7, 13).
sub get_max_triples {
    my ($n) = @_;
    die "not implemented\n";
}

1;
