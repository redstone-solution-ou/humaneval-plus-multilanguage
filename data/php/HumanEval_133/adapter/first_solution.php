<?php

/**
 * Returns the sum of the squares of the given numbers, where each number is
 * first rounded up to the nearest integer (its ceiling).
 *
 * Examples:
 *
 *     sum_squares([1, 2, 3]);      // 14
 *     sum_squares([1, 4, 9]);      // 98
 *     sum_squares([1, 3, 5, 7]);   // 84
 *     sum_squares([1.4, 4.2, 0]);  // 29
 *     sum_squares([-2.4, 1, 1]);   // 6
 *
 * @param list<int|float> $numbers
 */
function sum_squares(array $numbers): int
{
    $sum = 0;
    foreach ($numbers as $number) {
        $rounded = (int) ceil($number);
        $sum += $rounded * $rounded;
    }

    return $sum;
}
