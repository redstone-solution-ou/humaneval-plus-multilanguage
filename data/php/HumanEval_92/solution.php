<?php

declare(strict_types=1);

/**
 * Takes 3 numbers.
 *
 * Returns true if one of the numbers is equal to the sum of the other two, and
 * all the numbers are integers (of type int: a float such as 3.0 does not count
 * as an integer).
 * Returns false in any other case.
 *
 * Examples:
 *
 *     any_int(5, 2, 7);      // true
 *     any_int(3, 2, 2);      // false
 *     any_int(3, -2, 1);     // true
 *     any_int(3.6, -2.2, 2); // false
 */
function any_int(int|float $x, int|float $y, int|float $z): bool
{
    if (!is_int($x) || !is_int($y) || !is_int($z)) {
        return false;
    }

    // A sum that overflows becomes a float, which is never identical to an int.
    return $x + $y === $z || $x + $z === $y || $y + $z === $x;
}
