<?php

declare(strict_types=1);

/**
 * Returns true if all the numbers in the list are strictly below the threshold.
 *
 * Examples:
 *
 *     below_threshold([1, 2, 4, 10], 100); // true
 *     below_threshold([1, 20, 4, 10], 5);  // false
 *
 * @param list<int|float> $numbers   the numbers to check
 * @param int             $threshold the exclusive upper limit
 *
 * @return bool true if every number is below $threshold, false otherwise
 */
function below_threshold(array $numbers, int $threshold): bool
{
    foreach ($numbers as $number) {
        if ($number >= $threshold) {
            return false;
        }
    }

    return true;
}
