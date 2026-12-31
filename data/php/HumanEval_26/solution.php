<?php

declare(strict_types=1);

/**
 * From a list of integers, removes all the elements that occur more than once.
 * Keeps the order of the remaining elements the same as in the input.
 *
 * The result is a list: its keys are 0, 1, 2, ...
 *
 * Example:
 *
 *     remove_duplicates([1, 2, 3, 2, 4]); // [1, 3, 4]
 *
 * @param list<int> $numbers
 * @return list<int>
 */
function remove_duplicates(array $numbers): array
{
    $counts = array_count_values($numbers);

    return array_values(
        array_filter($numbers, fn(int $n): bool => $counts[$n] === 1)
    );
}
