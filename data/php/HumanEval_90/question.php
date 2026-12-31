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
    throw new \LogicException("not implemented");
}
