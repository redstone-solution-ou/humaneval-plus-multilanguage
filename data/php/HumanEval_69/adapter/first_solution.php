<?php

declare(strict_types=1);

/**
 * Returns the greatest integer that is greater than zero and whose frequency
 * in the list is greater than or equal to the value of the integer itself.
 *
 * The frequency of an integer is the number of times it appears in the list.
 * If no such value exists, returns -1.
 *
 * Examples:
 *
 *     search([4, 1, 2, 2, 3, 1]) === 2
 *     search([1, 2, 2, 3, 3, 3, 4, 4, 4]) === 3
 *     search([5, 5, 4, 4, 4]) === -1
 *
 * @param non-empty-list<positive-int> $numbers a non-empty list of positive integers
 *
 * @return int the greatest such integer, or -1 if there is none
 */
function search(array $numbers): int
{
    $greatest = -1;
    foreach (array_count_values($numbers) as $value => $frequency) {
        if ($value > 0 && $frequency >= $value && $value > $greatest) {
            $greatest = $value;
        }
    }

    return $greatest;
}
