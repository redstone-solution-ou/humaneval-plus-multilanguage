<?php

declare(strict_types=1);

/**
 * Takes a list of integers and returns true if two distinct elements of the
 * list (elements at two different positions) sum to zero, and false otherwise.
 *
 * Examples:
 *
 *     pairs_sum_to_zero([1, 3, 5, 0]);         // false
 *     pairs_sum_to_zero([1, 3, -2, 1]);        // false
 *     pairs_sum_to_zero([1, 2, 3, 7]);         // false
 *     pairs_sum_to_zero([2, 4, -5, 3, 5, 7]);  // true
 *     pairs_sum_to_zero([1]);                  // false
 *
 * @param list<int> $numbers
 */
function pairs_sum_to_zero(array $numbers): bool
{
    $seen = [];
    foreach ($numbers as $number) {
        // PHP_INT_MIN has no opposite in the int range.
        if ($number !== PHP_INT_MIN && isset($seen[-$number])) {
            return true;
        }
        $seen[$number] = true;
    }

    return false;
}
