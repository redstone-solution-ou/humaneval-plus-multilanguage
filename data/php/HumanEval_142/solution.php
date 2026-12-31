<?php

declare(strict_types=1);

/**
 * Transforms the entries of a list of integers according to their 0-based index,
 * and returns the sum of all the resulting entries:
 *
 * - an entry whose index is a multiple of 3 is squared;
 * - an entry whose index is a multiple of 4 and not a multiple of 3 is cubed;
 * - any other entry is left unchanged.
 *
 * The sum may not fit in a 64-bit int, so it is returned as a decimal integer
 * string, as the bcmath functions do (no decimal point and no leading zeros).
 *
 * Examples:
 *
 *     sum_squares([1, 2, 3]);            // "6"
 *     sum_squares([]);                   // "0"
 *     sum_squares([-1, -5, 2, -1, -5]);  // "-126"
 *
 * @param list<int> $numbers
 *
 * @return numeric-string the sum of the entries, as a decimal integer string
 */
function sum_squares(array $numbers): string
{
    $sum = '0';

    foreach ($numbers as $index => $number) {
        $exponent = match (true) {
            $index % 3 === 0 => '2',
            $index % 4 === 0 => '3',
            default => '1',
        };
        $sum = bcadd($sum, bcpow((string) $number, $exponent, 0), 0);
    }

    return $sum;
}
