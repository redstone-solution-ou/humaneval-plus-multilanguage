<?php

declare(strict_types=1);

/**
 * Given a non-negative integer $n, returns the sum of its decimal digits,
 * written in binary.
 *
 * Examples:
 *     solve(1000) returns "1"    (the sum of the digits is 1)
 *     solve(150)  returns "110"  (the sum of the digits is 6)
 *     solve(147)  returns "1100" (the sum of the digits is 12)
 *
 * @param int $n an integer, with 0 <= $n <= 10000
 *
 * @return string the sum of the decimal digits of $n, as a string of binary
 *                digits without a prefix or leading zeros ("0" for a sum of 0)
 */
function solve(int $n): string
{
    $sum = 0;
    while ($n > 0) {
        $sum += $n % 10;
        $n = intdiv($n, 10);
    }

    return decbin($sum);
}
