<?php

declare(strict_types=1);

/**
 * Given an array $arr of integers and a non-negative integer $k, return a list
 * of length $k with the $k largest numbers in $arr, sorted in ascending order.
 *
 * Example 1:
 *
 *     maximum([-3, -4, 5], 3) returns [-4, -3, 5]
 *
 * Example 2:
 *
 *     maximum([4, -4, 4], 2) returns [4, 4]
 *
 * Example 3:
 *
 *     maximum([-3, 2, 1, 2, -1, -2, 1], 1) returns [2]
 *
 * Notes:
 *   1. The length of the array is in the range [1, 1000].
 *   2. The elements of the array are in the range [-1000, 1000].
 *   3. 0 <= $k <= count($arr)
 *
 * @param list<int> $arr
 * @param int $k
 * @return list<int>
 */
function maximum(array $arr, int $k): array
{
    if ($k === 0) {
        return [];
    }

    sort($arr);

    return array_slice($arr, -$k);
}
