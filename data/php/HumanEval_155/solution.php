<?php

declare(strict_types=1);

/**
 * Given an integer, return an array that holds the number of its even
 * decimal digits and the number of its odd decimal digits, in that order.
 * The sign is not a digit.
 *
 * Examples:
 *   even_odd_count(-12) returns [1, 1]
 *   even_odd_count(123) returns [1, 2]
 *
 * @param int $num
 * @return array{int, int} The pair [even count, odd count].
 */
function even_odd_count(int $num): array
{
    // Work on the decimal text: abs(PHP_INT_MIN) does not fit in an int.
    $digits = ltrim((string) $num, '-');
    $even = 0;
    foreach (str_split($digits) as $digit) {
        if ((int) $digit % 2 === 0) {
            $even++;
        }
    }

    return [$even, strlen($digits) - $even];
}
