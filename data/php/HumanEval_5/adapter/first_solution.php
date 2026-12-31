<?php

declare(strict_types=1);

/**
 * Inserts the number $delimiter between every two consecutive elements of the list $numbers.
 *
 * Examples:
 *
 *     intersperse([], 4);        // []
 *     intersperse([1, 2, 3], 4); // [1, 4, 2, 4, 3]
 *
 * @param list<int> $numbers
 * @param int $delimiter
 *
 * @return list<int>
 */
function intersperse(array $numbers, int $delimiter): array
{
    $result = [];
    foreach ($numbers as $number) {
        if ($result !== []) {
            $result[] = $delimiter;
        }
        $result[] = $number;
    }

    return $result;
}
