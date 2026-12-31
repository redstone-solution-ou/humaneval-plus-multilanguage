<?php

declare(strict_types=1);

use BcMath\Number;

/**
 * Circular shift the digits of the integer $x: shift the digits right by $shift
 * and return the result as a string.
 * If $shift > number of digits, return the digits reversed.
 *
 * Both arguments are non-negative integers of arbitrary size.
 *
 * Examples:
 *
 *     circular_shift(new Number(12), new Number(1)); // "21"
 *     circular_shift(new Number(12), new Number(2)); // "12"
 *
 * @param Number $x     The integer whose digits are shifted (scale 0).
 * @param Number $shift The number of positions to shift by (scale 0).
 *
 * @return string The shifted digits, with any leading zeros kept.
 */
function circular_shift(Number $x, Number $shift): string
{
    $digits = (string) $x;
    $length = strlen($digits);

    if ($shift->compare($length) > 0) {
        return strrev($digits);
    }

    // The shift is at most the number of digits here, so it fits in an int.
    $split = $length - (int) (string) $shift;

    return substr($digits, $split) . substr($digits, 0, $split);
}
