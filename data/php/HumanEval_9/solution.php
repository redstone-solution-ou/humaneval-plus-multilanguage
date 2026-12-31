<?php

declare(strict_types=1);

/**
 * From a given list of integers, generate a list of the rolling maximum element
 * found until the given moment in the sequence.
 *
 * Example:
 *
 *     rolling_max([1, 2, 3, 2, 3, 4, 2]) // [1, 2, 3, 3, 3, 4, 4]
 *
 * @param list<int> $numbers
 * @return list<int>
 */
function rolling_max(array $numbers): array
{
    $result = [];
    $max = PHP_INT_MIN;

    foreach ($numbers as $number) {
        $max = max($max, $number);
        $result[] = $max;
    }

    return $result;
}
