<?php

declare(strict_types=1);

/**
 * Returns the greatest common divisor of two integers.
 */
function gcd(int $a, int $b): int
{
    while ($b !== 0) {
        [$a, $b] = [$b, $a % $b];
    }

    return $a;
}

/**
 * Simplifies the expression $x * $n, and tells whether it is a whole number.
 *
 * Both $x and $n are string representations of a fraction, in the format
 * <numerator>/<denominator>, where both the numerator and the denominator
 * are positive whole numbers.
 *
 * You can assume that $x and $n are valid fractions, and that they do not
 * have zero as denominator.
 *
 * Examples:
 *
 *     simplify("1/5", "5/1");   // true
 *     simplify("1/6", "2/1");   // false
 *     simplify("7/10", "10/2"); // false
 *
 * @param string $x The first fraction
 * @param string $n The second fraction
 *
 * @return bool true if $x * $n evaluates to a whole number, false otherwise
 */
function simplify(string $x, string $n): bool
{
    [$a, $b] = array_map(intval(...), explode('/', $x));
    [$c, $d] = array_map(intval(...), explode('/', $n));

    // Cancel the common factors instead of multiplying, to avoid an overflow.
    $g = gcd($a, $b);
    $a = intdiv($a, $g);
    $b = intdiv($b, $g);

    $g = gcd($c, $d);
    $c = intdiv($c, $g);
    $d = intdiv($d, $g);

    // The product is whole when each denominator divides the other numerator.
    return $a % $d === 0 && $c % $b === 0;
}
