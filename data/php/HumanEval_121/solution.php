<?php

declare(strict_types=1);

/**
 * Given a non-empty list of integers, return the sum of all of the odd elements
 * that are in even positions (positions are counted from 0).
 *
 * Examples:
 *
 *     solution([5, 8, 7, 1]);       // => 12
 *     solution([3, 3, 3, 3, 3]);    // => 9
 *     solution([30, 13, 24, 321]);  // => 0
 *
 * @param list<int> $lst
 */
function solution(array $lst): int
{
    $sum = 0;
    foreach ($lst as $i => $value) {
        if ($i % 2 === 0 && $value % 2 !== 0) {
            $sum += $value;
        }
    }

    return $sum;
}
