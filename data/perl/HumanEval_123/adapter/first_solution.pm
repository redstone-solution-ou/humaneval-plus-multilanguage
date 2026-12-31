package Solution;

use strict;
use warnings;

use Math::BigInt;

# get_odd_collatz($n)
#
# Given a positive integer $n (a Math::BigInt object), return a reference to a
# sorted array that has the odd numbers in the Collatz sequence of $n. The
# numbers in the array are Math::BigInt objects too, because $n and the terms
# of its sequence can be larger than a native 64-bit integer.
#
# The Collatz conjecture is a conjecture in mathematics that concerns a
# sequence defined as follows: start with any positive integer n. Then each
# term is obtained from the previous term as follows: if the previous term is
# even, the next term is one half of the previous term. If the previous term is
# odd, the next term is 3 times the previous term plus 1. The conjecture is
# that no matter what value of n, the sequence will always reach 1.
#
# Note:
#   1. The Collatz sequence of 1 is [1].
#   2. The returned array is sorted in increasing numeric order.
#
# For example:
#   get_odd_collatz(Math::BigInt->new(5))   # returns [1, 5] (as Math::BigInt objects)
#   # The Collatz sequence for 5 is [5, 16, 8, 4, 2, 1], so the odd numbers
#   # are only 1 and 5.
sub get_odd_collatz {
    my ($n) = @_;

    # Work on a copy, so that the caller's object does not change.
    my $term = Math::BigInt->new("$n");
    my @odd  = (Math::BigInt->new(1));

    while (!$term->is_one) {
        if ($term->is_odd) {
            push @odd, $term->copy;
            $term = $term * 3 + 1;
        }
        else {
            $term = $term / 2;
        }
    }

    return [ sort { $a <=> $b } @odd ];
}

1;
