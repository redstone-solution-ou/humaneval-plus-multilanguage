<?php

/**
 * Returns the median of the numbers in a non-empty list.
 *
 * The list is not necessarily sorted. If it has an odd number of elements, the
 * median is the middle element in sorted order. If it has an even number of
 * elements, the median is the mean of the two middle elements, as a float.
 *
 * Examples:
 *
 *     median([3, 1, 2, 4, 5]);            // 3
 *     median([-10, 4, 6, 1000, 10, 20]);  // 8.0
 *
 * @param list<int|float> $numbers
 */
function median(array $numbers): int|float
{
    sort($numbers);
    $count = count($numbers);
    $middle = intdiv($count, 2);

    if ($count % 2 === 1) {
        return $numbers[$middle];
    }

    return ($numbers[$middle - 1] + $numbers[$middle]) / 2.0;
}
