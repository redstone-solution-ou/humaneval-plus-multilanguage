<?php

declare(strict_types=1);

/**
 * Returns the sum of the magnitudes of the integers in $arr, multiplied by the
 * product of the signs of all the numbers in the array. The sign of a number
 * is 1, -1 or 0.
 *
 * Returns null for an empty array.
 *
 * Examples:
 *
 *     prod_signs([1, 2, 2, -4]) // -9
 *     prod_signs([0, 1])        // 0
 *     prod_signs([])            // null
 *
 * @param list<int> $arr
 * @return int|null
 */
function prod_signs(array $arr): ?int
{
    if ($arr === []) {
        return null;
    }

    $sum = 0;
    $sign = 1;
    foreach ($arr as $n) {
        $sum += abs($n);
        $sign *= $n <=> 0;
    }

    return $sum * $sign;
}
