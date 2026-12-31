package Solution;

use strict;
use warnings;

# poly($xs, $x)
#
# Evaluates the polynomial with coefficients @$xs at the point $x.
# Returns $xs->[0] + $xs->[1] * $x + $xs->[2] * $x**2 + ... + $xs->[n] * $x**n
sub poly {
    my ($xs, $x) = @_;
    my $sum = 0;
    $sum += $xs->[$_] * $x**$_ for 0 .. $#$xs;
    return $sum;
}

# find_zero($xs)
#
# $xs is a reference to an array of the integer coefficients of a polynomial.
# Returns a number $x such that poly($xs, $x) = 0.
# Returns only one zero point, even if there are many.
# Moreover, @$xs always has an even number of coefficients and its last
# coefficient (the one of the highest power) is not zero, as this guarantees
# a solution.
#
# Examples:
#   # f(x) = 1 + 2x
#   sprintf("%.2f", find_zero([1, 2]))             # "-0.50"
#
#   # (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
#   sprintf("%.2f", find_zero([-6, 11, -6, 1]))    # "1.00"
sub find_zero {
    my ($xs) = @_;
    die "not implemented\n";
}

1;
