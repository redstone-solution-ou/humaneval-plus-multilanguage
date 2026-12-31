<?php

declare(strict_types=1);

/**
 * Plucks one node from a branch of a tree.
 *
 * The branch is given as a list of non-negative integers. The plucked node is
 * the node with the smallest even value. If several nodes have the same
 * smallest even value, pluck the one that has the smallest index.
 *
 * Return the plucked node as a list, [smallest value, its index].
 * If there are no even values or the given array is empty, return [].
 *
 * Example 1:
 *     pluck([4, 2, 3]) returns [2, 1]
 *     Explanation: 2 is the smallest even value, and its smallest index is 1.
 *
 * Example 2:
 *     pluck([1, 2, 3]) returns [2, 1]
 *     Explanation: 2 is the smallest even value, and its smallest index is 1.
 *
 * Example 3:
 *     pluck([]) returns []
 *
 * Example 4:
 *     pluck([5, 0, 3, 0, 4, 2]) returns [0, 1]
 *     Explanation: 0 is the smallest even value, but there are two zeros,
 *                  so we choose the first zero, which has the smallest index.
 *
 * Constraints:
 *     - 0 <= count($arr) <= 10000
 *     - 0 <= $arr[$i]
 *
 * @param list<int> $arr the values of the nodes
 * @return list<int> [smallest even value, its index], or [] if there is none
 */
function pluck(array $arr): array
{
    $best = [];
    foreach ($arr as $index => $value) {
        if ($value % 2 === 0 && ($best === [] || $value < $best[0])) {
            $best = [$value, $index];
        }
    }

    return $best;
}
