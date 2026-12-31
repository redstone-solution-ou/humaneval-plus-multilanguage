package Solution;

use strict;
use warnings;

# Number of ways to choose 3 items out of $m.
sub _choose3 {
    my ($m) = @_;
    return 0 if $m < 3;
    return $m * ($m - 1) * ($m - 2) / 6;
}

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

    # a[i] % 3 is 0 when i % 3 == 2, and 1 otherwise. A sum of three such
    # values is a multiple of 3 only when all three remainders are equal.
    my $zeros = int(($n + 1) / 3);
    my $ones  = $n - $zeros;

    return _choose3($zeros) + _choose3($ones);
}

1;
