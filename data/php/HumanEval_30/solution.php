<?php

declare(strict_types=1);

/**
 * Returns only the positive numbers of the list, in their original order.
 * The result is a list: its keys are 0, 1, 2, ...
 *
 * Examples:
 *
 *     get_positive([-1, 2, -4, 5, 6]);
 *     // [2, 5, 6]
 *
 *     get_positive([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10]);
 *     // [5, 3, 2, 3, 9, 123, 1]
 *
 * @param list<int|float> $numbers
 * @return list<int|float>
 */
function get_positive(array $numbers): array
{
    return array_values(array_filter($numbers, fn (int|float $n): bool => $n > 0));
}
