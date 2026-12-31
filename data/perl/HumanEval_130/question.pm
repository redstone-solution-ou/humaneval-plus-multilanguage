package Solution;

use strict;
use warnings;

# Everyone knows the Fibonacci sequence, it was studied deeply by
# mathematicians in the last couple of centuries. However, what people don't
# know is the Tribonacci sequence.
#
# The Tribonacci sequence T is defined by the recurrence:
#
#   T(1) = 3
#   T(n) = 1 + n / 2, if n is even
#   T(n) = T(n - 1) + T(n - 2) + T(n + 1), if n is odd
#
# For example:
#
#   T(2) = 1 + (2 / 2) = 2
#   T(4) = 3
#   T(3) = T(2) + T(1) + T(4)
#        = 2 + 3 + 3 = 8
#
# Given a non-negative integer $n, return a reference to an array of the
# first $n + 1 numbers of the Tribonacci sequence, T(0) to T($n).
#
# Examples:
#
#   tri(3)    # [1, 3, 2, 8]
sub tri {
    my ($n) = @_;
    die "not implemented\n";
}

1;
