<?php

declare(strict_types=1);

/**
 * Returns the sorted, unique elements that two lists have in common.
 *
 * The result is a list (consecutive keys from 0) in ascending order.
 *
 * Examples:
 *
 *     common([1, 4, 3, 34, 653, 2, 5], [5, 7, 1, 5, 9, 653, 121]); // [1, 5, 653]
 *     common([5, 3, 2, 8], [3, 2]); // [2, 3]
 *
 * @param list<int> $l1
 * @param list<int> $l2
 *
 * @return list<int>
 */
function common(array $l1, array $l2): array
{
    $result = array_unique(array_intersect($l1, $l2));
    sort($result);

    return $result;
}
