<?php

declare(strict_types=1);

/**
 * Given a list of integers $nums, find the minimum sum of any non-empty
 * sub-array (contiguous run of elements) of $nums.
 *
 * Examples:
 *
 *     min_sub_array_sum([2, 3, 4, 1, 2, 4]) === 1
 *     min_sub_array_sum([-1, -2, -3]) === -6
 *
 * @param non-empty-list<int> $nums
 */
function min_sub_array_sum(array $nums): int
{
    $best = $nums[0];
    $current = 0;

    foreach ($nums as $num) {
        // Minimum sum of a sub-array that ends at this element.
        $current = min($current, 0) + $num;
        $best = min($best, $current);
    }

    return $best;
}
