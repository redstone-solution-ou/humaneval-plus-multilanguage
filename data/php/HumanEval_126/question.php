<?php

declare(strict_types=1);

/**
 * Given a list of numbers, returns whether or not they are sorted
 * in ascending order. If the list has more than 1 duplicate of the same
 * number, returns false. Assume no negative numbers and only integers.
 *
 * Examples:
 *
 *     is_sorted([5]);                   // true
 *     is_sorted([1, 2, 3, 4, 5]);       // true
 *     is_sorted([1, 3, 2, 4, 5]);       // false
 *     is_sorted([1, 2, 3, 4, 5, 6]);    // true
 *     is_sorted([1, 2, 3, 4, 5, 6, 7]); // true
 *     is_sorted([1, 3, 2, 4, 5, 6, 7]); // false
 *     is_sorted([1, 2, 2, 3, 3, 4]);    // true
 *     is_sorted([1, 2, 2, 2, 3, 4]);    // false
 *
 * @param list<int> $numbers
 */
function is_sorted(array $numbers): bool
{
    throw new \LogicException("not implemented");
}
