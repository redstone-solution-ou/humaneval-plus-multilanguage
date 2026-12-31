<?php

declare(strict_types=1);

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
    throw new \LogicException("not implemented");
}
