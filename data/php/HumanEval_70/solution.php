<?php

declare(strict_types=1);

/**
 * Returns the given integers in "strange" order.
 *
 * Strange sorting starts with the minimum value, then takes the maximum of
 * the remaining integers, then the minimum of the remaining ones, and so on.
 *
 * Examples:
 *
 *     strange_sort_list([1, 2, 3, 4]); // [1, 4, 2, 3]
 *     strange_sort_list([5, 5, 5, 5]); // [5, 5, 5, 5]
 *     strange_sort_list([]);           // []
 *
 * @param list<int> $numbers
 *
 * @return list<int>
 */
function strange_sort_list(array $numbers): array
{
    sort($numbers);

    $result = [];
    $low = 0;
    $high = count($numbers) - 1;

    while ($low <= $high) {
        $result[] = $numbers[$low++];
        if ($low <= $high) {
            $result[] = $numbers[$high--];
        }
    }

    return $result;
}
