<?php

declare(strict_types=1);

/**
 * Given a non-empty array of integers $arr and an integer $k, return
 * the sum of the elements with at most two digits from the first $k elements of $arr.
 * The minus sign of a negative number does not count as a digit.
 *
 * Example:
 *
 *     add_elements([111, 21, 3, 4000, 5, 6, 7, 8, 9], 4) // returns 24, the sum of 21 + 3
 *
 * Constraints:
 *     1. 1 <= count($arr) <= 100
 *     2. 1 <= $k <= count($arr)
 *
 * @param list<int> $arr
 * @param int $k
 * @return int
 */
function add_elements(array $arr, int $k): int
{
    $sum = 0;
    foreach (array_slice($arr, 0, $k) as $x) {
        if ($x > -100 && $x < 100) {
            $sum += $x;
        }
    }
    return $sum;
}
