<?php

declare(strict_types=1);

/**
 * Returns the number of elements of the array that are greater than 10 and
 * whose first and last digits are both odd (1, 3, 5, 7, 9).
 *
 * Examples:
 *
 *     special_filter([15, -73, 14, -15]);          // 1
 *     special_filter([33, -2, -3, 45, 21, 109]);   // 2
 *
 * @param list<int> $nums
 * @return int
 */
function special_filter(array $nums): int
{
    $count = 0;
    foreach ($nums as $num) {
        if ($num <= 10) {
            continue;
        }
        $first = (int) ((string) $num)[0];
        if ($first % 2 === 1 && $num % 2 === 1) {
            $count++;
        }
    }

    return $count;
}
