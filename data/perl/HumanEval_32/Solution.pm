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

    my $tol = 1e-5;

    # Newton's method from 0: it finds a zero near 0, where the polynomial
    # can be evaluated accurately in doubles.
    my @dxs = map { $xs->[$_] * $_ } 1 .. $#$xs;
    my $x = 0.0;
    my ($best, $best_abs) = ($x, abs(poly($xs, $x)));
    for (1 .. 1000) {
        my $fx = poly($xs, $x);
        last if $fx != $fx;    # NaN
        ($best, $best_abs) = ($x, abs($fx)) if abs($fx) < $best_abs;
        last if abs($fx) < $tol;
        my $dfx = poly(\@dxs, $x);
        last if $dfx == 0 || $dfx != $dfx;
        $x = $x - $fx / $dfx;
    }
    return $best if $best_abs < $tol;

    # Otherwise, bisect each interval between the points 0 and +-2**k where
    # the polynomial changes sign, from the smallest interval to the largest.
    my @points = (0.0);
    for my $k (-30 .. 64) {
        unshift @points, -(2.0**$k);
        push @points, 2.0**$k;
    }
    my @values = map { poly($xs, $_) } @points;
    my @order = sort { abs($points[$a]) + abs($points[$a + 1]) <=> abs($points[$b]) + abs($points[$b + 1]) }
        0 .. $#points - 1;
    for my $i (@order) {
        my ($begin, $end) = ($points[$i], $points[$i + 1]);
        my ($f_begin, $f_end) = ($values[$i], $values[$i + 1]);
        for ([$begin, $f_begin], [$end, $f_end]) {
            ($best, $best_abs) = ($_->[0], abs($_->[1])) if abs($_->[1]) < $best_abs;
        }
        return $best if $best_abs < $tol;
        next unless ($f_begin < 0 && $f_end > 0) || ($f_begin > 0 && $f_end < 0);
        my $center = ($begin + $end) / 2;
        while ($begin < $center && $center < $end) {
            my $f_center = poly($xs, $center);
            ($best, $best_abs) = ($center, abs($f_center)) if abs($f_center) < $best_abs;
            last if $best_abs < $tol;
            if (($f_center > 0) == ($f_begin > 0)) {
                ($begin, $f_begin) = ($center, $f_center);
            }
            else {
                $end = $center;
            }
            $center = ($begin + $end) / 2;
        }
        return $best if $best_abs < $tol;
    }
    return $best;
}

1;
