<?php

declare(strict_types=1);

/**
 * Given a non-empty list of integers, returns the sum of the even elements
 * that are at odd indices (indices start at 0).
 *
 * Example:
 *
 *     add([4, 2, 6, 7]); // 2
 *
 * @param non-empty-list<int> $numbers
 */
function add(array $numbers): int
{
    $sum = 0;
    $count = count($numbers);
    for ($i = 1; $i < $count; $i += 2) {
        if ($numbers[$i] % 2 === 0) {
            $sum += $numbers[$i];
        }
    }

    return $sum;
}
