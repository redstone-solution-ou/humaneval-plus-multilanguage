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
 * Returns a point $x such that poly($xs, $x) = 0.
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
    $atZero = poly($xs, 0.0);
    if ($atZero == 0.0) {
        return 0.0;
    }

    // Bisects between two points where the polynomial has opposite signs.
    // Returns the point where it is closest to zero, and its absolute value.
    $bisect = function (float $a, float $atA, float $b) use ($xs): array {
        $best = $a;
        $bestError = abs($atA);
        for ($step = 0; $step < 2200 && $bestError > 0; $step++) {
            $center = ($a + $b) / 2.0;
            if ($center == $a || $center == $b) {
                break;
            }

            $atCenter = poly($xs, $center);
            if (abs($atCenter) < $bestError) {
                $best = $center;
                $bestError = abs($atCenter);
            }

            if (($atCenter > 0) === ($atA > 0)) {
                $a = $center;
                $atA = $atCenter;
            } else {
                $b = $center;
            }
        }

        return [$best, $bestError];
    };

    // Scan outwards from zero, on both sides, with 16 points per octave.
    // The zeros of small magnitude come first: they are the best conditioned.
    // A zero of large magnitude may have no float where the polynomial is
    // within the tolerance, so the scan goes on until a zero is good enough.
    $best = 0.0;
    $bestError = abs($atZero);
    $previous = [1 => [0.0, $atZero], -1 => [0.0, $atZero]];
    for ($k = -24; $k <= 64; $k++) {
        for ($m = 16; $m < 32; $m++) {
            $magnitude = $m * 2.0 ** $k;
            foreach ([1, -1] as $sign) {
                if ($previous[$sign] === null) {
                    continue;
                }

                $x = $sign * $magnitude;
                $value = poly($xs, $x);
                if (!is_finite($value)) {
                    $previous[$sign] = null;
                    continue;
                }
                if ($value == 0.0) {
                    return $x;
                }

                [$before, $atBefore] = $previous[$sign];
                if (($value > 0) !== ($atBefore > 0)) {
                    [$root, $error] = $bisect($before, $atBefore, $x);
                    if ($error <= 1e-4) {
                        return $root;
                    }
                    if ($error < $bestError) {
                        $best = $root;
                        $bestError = $error;
                    }
                }
                $previous[$sign] = [$x, $value];
            }
        }
    }

    return $best;
}
