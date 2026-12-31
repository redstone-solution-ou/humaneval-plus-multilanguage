package Solution;

use strict;
use warnings;

use Math::BigInt;

# f($n)
#
# Takes a non-negative integer $n and returns a reference to an array of
# size $n, such that the value of the element for index i is the factorial
# of i if i is even, or the sum of the numbers from 1 to i otherwise.
# i starts from 1 (so the first element of the array is the one for i = 1).
# The factorial of i is the multiplication of the numbers from 1 to i
# (1 * 2 * ... * i).
#
# The factorials can exceed 64 bits, so each element of the result is a
# Math::BigInt object, with the exact value.
#
# Example:
#   f(5)    # [1, 2, 6, 24, 15]
sub f {
    my ($n) = @_;
    my @result;
    my $factorial = Math::BigInt->new(1);
    my $sum       = Math::BigInt->new(0);
    for my $i (1 .. $n) {
        $factorial->bmul($i);
        $sum->badd($i);
        push @result, $i % 2 == 0 ? $factorial->copy : $sum->copy;
    }
    return \@result;
}

1;
