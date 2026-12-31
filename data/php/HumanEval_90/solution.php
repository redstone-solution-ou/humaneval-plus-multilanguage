<?php

declare(strict_types=1);

/**
 * Returns the second smallest distinct value of a list of integers,
 * or null if there is no such value.
 *
 * Examples:
 *
 *     next_smallest([1, 2, 3, 4, 5]) === 2
 *     next_smallest([5, 1, 4, 3, 2]) === 2
 *     next_smallest([]) === null
 *     next_smallest([1, 1]) === null
 *
 * @param list<int> $numbers
 */
function next_smallest(array $numbers): ?int
{
    $smallest = null;
    $second = null;

    foreach ($numbers as $number) {
        if ($smallest === null || $number < $smallest) {
            $second = $smallest;
            $smallest = $number;
        } elseif ($number > $smallest && ($second === null || $number < $second)) {
            $second = $number;
        }
    }

    return $second;
}
