package Solution;

use strict;
use warnings;

use Math::BigInt;

# The FibFib number sequence is a sequence similar to the Fibonacci sequence
# that is defined as follows:
#
#     fibfib(0) == 0
#     fibfib(1) == 0
#     fibfib(2) == 1
#     fibfib($n) == fibfib($n-1) + fibfib($n-2) + fibfib($n-3)
#
# Write a function to efficiently compute the $n-th element of the FibFib
# number sequence.
#
# $n is a non-negative integer. The result is a Math::BigInt, because the
# elements of the sequence can exceed the range of a 64-bit integer.
#
# Examples:
#
#     fibfib(1)    # 0
#     fibfib(5)    # 4
#     fibfib(8)    # 24
sub fibfib {
    my ($n) = @_;
    die "not implemented\n";
}

1;
