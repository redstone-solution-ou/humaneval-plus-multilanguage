package Solution;

use strict;
use warnings;

use Math::BigInt;

# The Fib4 number sequence is a sequence similar to the Fibonacci sequence
# that is defined as follows:
#
#     fib4(0) -> 0
#     fib4(1) -> 0
#     fib4(2) -> 2
#     fib4(3) -> 0
#     fib4(n) -> fib4(n-1) + fib4(n-2) + fib4(n-3) + fib4(n-4)
#
# Write a function to efficiently compute the n-th element of the fib4 number
# sequence. Do not use recursion.
#
# $n is a non-negative integer. The result can be much larger than a 64-bit
# integer, so it is returned as a Math::BigInt object.
#
#     fib4(5)    # 4
#     fib4(6)    # 8
#     fib4(7)    # 14
sub fib4 {
    my ($n) = @_;

    # Sliding window of four consecutive elements, starting at index 0.
    my @window = map { Math::BigInt->new($_) } (0, 0, 2, 0);
    for (1 .. $n) {
        push @window, $window[0] + $window[1] + $window[2] + $window[3];
        shift @window;
    }
    return $window[0];
}

1;
