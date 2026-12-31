<?php

/**
 * You are given a rectangular grid of wells. Each row represents a single well,
 * and each 1 in a row represents a single unit of water.
 * Each well has a corresponding bucket that can be used to extract water from it,
 * and all buckets have the same capacity.
 * Your task is to use the buckets to empty the wells.
 * Return the number of times you need to lower the buckets.
 *
 * Example 1:
 *     max_fill([[0, 0, 1, 0], [0, 1, 0, 0], [1, 1, 1, 1]], 1) === 6
 *
 * Example 2:
 *     max_fill([[0, 0, 1, 1], [0, 0, 0, 0], [1, 1, 1, 1], [0, 1, 1, 1]], 2) === 5
 *
 * Example 3:
 *     max_fill([[0, 0, 0], [0, 0, 0]], 5) === 0
 *
 * Constraints:
 *   - all wells have the same length
 *   - 1 <= count($grid) <= 10^2
 *   - 1 <= count($grid[$i]) <= 10^2
 *   - $grid[$i][$j] is 0 or 1
 *   - 1 <= $capacity <= 10
 *
 * @param list<list<int>> $grid     The wells, one per row
 * @param int             $capacity The capacity of each bucket
 *
 * @return int The number of times the buckets are lowered
 */
function max_fill(array $grid, int $capacity): int
{
    $times = 0;
    foreach ($grid as $well) {
        $times += intdiv(array_sum($well) + $capacity - 1, $capacity);
    }

    return $times;
}
