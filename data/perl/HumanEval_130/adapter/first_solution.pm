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
    my @t = (1);
    for my $i (1 .. $n) {
        if ($i == 1) {
            push @t, 3;
        }
        elsif ($i % 2 == 0) {
            push @t, 1 + $i / 2;
        }
        else {
            # T($i + 1) has an even index, so its value is known directly.
            push @t, $t[$i - 1] + $t[$i - 2] + 1 + ($i + 1) / 2;
        }
    }
    return \@t;
}

1;
