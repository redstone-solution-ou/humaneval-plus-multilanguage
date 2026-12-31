<?php

/**
 * Returns the list with each element incremented by 1.
 *
 * Integers stay integers, and floats stay floats.
 *
 * Examples:
 *
 *     incr_list([1, 2, 3]);
 *     // [2, 3, 4]
 *
 *     incr_list([5, 3, 5, 2, 3, 3, 9, 0, 123]);
 *     // [6, 4, 6, 3, 4, 4, 10, 1, 124]
 *
 * @param list<int|float> $numbers
 * @return list<int|float>
 */
function incr_list(array $numbers): array
{
    return array_map(static fn (int|float $x): int|float => $x + 1, $numbers);
}
