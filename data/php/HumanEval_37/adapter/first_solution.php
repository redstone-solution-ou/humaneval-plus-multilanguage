<?php

declare(strict_types=1);

/**
 * Returns a list that is identical to $numbers at the odd indices, while its
 * values at the even indices are the values at the even indices of $numbers,
 * sorted in ascending order. Indices start at 0.
 *
 * Examples:
 *
 *     sort_even([1, 2, 3]);    // [1, 2, 3]
 *     sort_even([5, 6, 3, 4]); // [3, 6, 5, 4]
 *
 * @param list<int|float> $numbers
 *
 * @return list<int|float>
 */
function sort_even(array $numbers): array
{
    $count = count($numbers);

    $evens = [];
    for ($i = 0; $i < $count; $i += 2) {
        $evens[] = $numbers[$i];
    }
    sort($evens);

    foreach ($evens as $k => $value) {
        $numbers[2 * $k] = $value;
    }

    return $numbers;
}
