package Solution;

use strict;
use warnings;

use Math::BigInt;

# starts_one_ends($n)
#
# Given a positive integer $n, return the count of the $n-digit positive
# integers that start or end with 1.
#
# The count can be far larger than a native integer, so it is returned as a
# Math::BigInt object.
sub starts_one_ends {
    my ($n) = @_;
    return Math::BigInt->new(1) if $n == 1;

    # Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
    # The total is 18 * 10^(n-2), written directly in decimal.
    return Math::BigInt->new('18' . '0' x ($n - 2));
}

1;
