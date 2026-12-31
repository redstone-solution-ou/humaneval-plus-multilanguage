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
# Returns a number $x such that poly($xs, $x) is zero, within a tolerance:
# abs(poly($xs, $x)) <= 1e-4.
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
#   sprintf("%.2f", find_zero([-6, 11, -6, 1]))    # "1.00" (2 and 3 are also zeros)
sub find_zero {
    my ($xs) = @_;

    # Widen the interval until the polynomial changes sign on it.
    my ($begin, $end) = (-1.0, 1.0);
    my ($f_begin, $f_end) = (poly($xs, $begin), poly($xs, $end));
    while ($f_begin * $f_end > 0) {
        $begin *= 2;
        $end   *= 2;
        ($f_begin, $f_end) = (poly($xs, $begin), poly($xs, $end));
    }

    # Keep the point with the smallest absolute value of the polynomial.
    my ($best, $best_abs) = ($begin, abs($f_begin));
    ($best, $best_abs) = ($end, abs($f_end)) if abs($f_end) < $best_abs;

    # Bisect until an exact zero, or until no double is left in between.
    my $center = ($begin + $end) / 2;
    while ($best_abs > 0 && $begin < $center && $center < $end) {
        my $f_center = poly($xs, $center);
        if (abs($f_center) < $best_abs) {
            ($best, $best_abs) = ($center, abs($f_center));
        }
        if ($f_center * $f_begin > 0) {
            ($begin, $f_begin) = ($center, $f_center);
        }
        else {
            $end = $center;
        }
        $center = ($begin + $end) / 2;
    }
    return $best;
}

1;
