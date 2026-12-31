<?php

declare(strict_types=1);

/**
 * Checks whether a list of integers contains three elements, at three
 * distinct positions, that sum to zero.
 *
 * Examples:
 *
 *     triples_sum_to_zero([1, 3, 5, 0]);         // false
 *     triples_sum_to_zero([1, 3, -2, 1]);        // true
 *     triples_sum_to_zero([1, 2, 3, 7]);         // false
 *     triples_sum_to_zero([2, 4, -5, 3, 9, 7]);  // true
 *     triples_sum_to_zero([1]);                  // false
 *
 * @param list<int> $numbers
 *
 * @return bool true if such a triple exists, false otherwise
 */
function triples_sum_to_zero(array $numbers): bool
{
    $count = count($numbers);

    for ($i = 0; $i < $count - 2; $i++) {
        for ($j = $i + 1; $j < $count - 1; $j++) {
            for ($k = $j + 1; $k < $count; $k++) {
                if ($numbers[$i] + $numbers[$j] + $numbers[$k] === 0) {
                    return true;
                }
            }
        }
    }

    return false;
}
