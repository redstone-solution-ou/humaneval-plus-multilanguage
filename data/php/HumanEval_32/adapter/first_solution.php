<?php

declare(strict_types=1);

/**
 * Evaluates the polynomial with coefficients $xs at the point $x.
 *
 * Returns $xs[0] + $xs[1] * $x + $xs[2] * $x^2 + ... + $xs[n] * $x^n.
 *
 * @param list<int> $xs
 */
function poly(array $xs, float $x): float
{
    $sum = 0.0;
    foreach ($xs as $i => $coeff) {
        $sum += $coeff * $x ** $i;
    }

    return $sum;
}

/**
 * Finds a zero of a polynomial.
 *
 * $xs holds the coefficients of the polynomial, from the constant term up.
 * Returns a point $x such that poly($xs, $x) = 0, within a tolerance:
 * abs(poly($xs, $x)) must be at most 1e-4.
 * Returns only one zero, even if there are many.
 *
 * $xs has an even number of coefficients, and its last coefficient (the one
 * of the highest power) is not zero, which guarantees that a zero exists.
 *
 * Examples:
 *
 *     // f(x) = 1 + 2x
 *     round(find_zero([1, 2]), 2); // -0.5
 *
 *     // (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
 *     round(find_zero([-6, 11, -6, 1]), 2); // 1.0
 *
 * @param list<int> $xs
 */
function find_zero(array $xs): float
{
    // Widen the interval until the polynomial changes sign over it.
    $begin = -1.0;
    $end = 1.0;
    $atBegin = poly($xs, $begin);
    $atEnd = poly($xs, $end);
    while ($atBegin * $atEnd > 0) {
        $begin *= 2.0;
        $end *= 2.0;
        $atBegin = poly($xs, $begin);
        $atEnd = poly($xs, $end);
    }

    // Keep the point where the polynomial is closest to zero.
    $best = abs($atBegin) <= abs($atEnd) ? $begin : $end;
    $bestError = min(abs($atBegin), abs($atEnd));

    // Bisect until no float is left between the two bounds.
    while ($bestError > 0) {
        $center = ($begin + $end) / 2.0;
        if ($center <= $begin || $center >= $end) {
            break;
        }

        $atCenter = poly($xs, $center);
        if (abs($atCenter) < $bestError) {
            $best = $center;
            $bestError = abs($atCenter);
        }

        if ($atCenter * $atBegin > 0) {
            $begin = $center;
            $atBegin = $atCenter;
        } else {
            $end = $center;
        }
    }

    return $best;
}
