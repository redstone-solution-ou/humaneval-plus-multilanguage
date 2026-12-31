<?php

declare(strict_types=1);

/**
 * Returns the sum of the squares of the odd integers in a list of numbers.
 *
 * Negative numbers and numbers that are not integers are ignored. A value of
 * type float is never an integer here, even when it has no fractional part
 * (3.0 is ignored).
 *
 * If the list is empty, returns 0.
 *
 * Examples:
 *
 *     double_the_difference([1, 3, 2, 0]);  // 1 + 9 + 0 + 0 = 10
 *     double_the_difference([-1, -2, 0]);   // 0
 *     double_the_difference([9, -2]);       // 81
 *     double_the_difference([0]);           // 0
 *
 * @param list<int|float> $numbers
 */
function double_the_difference(array $numbers): int
{
    $sum = 0;
    foreach ($numbers as $number) {
        if (is_int($number) && $number > 0 && $number % 2 !== 0) {
            $sum += $number * $number;
        }
    }

    return $sum;
}
