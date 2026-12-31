package Solution;

use strict;
use warnings;

# derivative($xs)
#
# $xs is a reference to an array of the coefficients of a polynomial:
#   $xs->[0] + $xs->[1] * x + $xs->[2] * x^2 + ...
#
# Returns the derivative of this polynomial in the same form, as a reference
# to an array of coefficients.
#
#   derivative([3, 1, 2, 4, 5])    # [1, 4, 12, 20]
#   derivative([1, 2, 3])          # [2, 6]
sub derivative {
    my ($xs) = @_;
    return [ map { $_ * $xs->[$_] } 1 .. $#{$xs} ];
}

1;
