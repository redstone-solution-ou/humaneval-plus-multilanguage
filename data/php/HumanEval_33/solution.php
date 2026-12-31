<?php

declare(strict_types=1);

/**
 * Takes a list and returns a new list that is identical to $values at the
 * indices that are not divisible by three, while its values at the indices
 * that are divisible by three are the values of $values at those same indices,
 * but sorted in ascending order.
 *
 * The values at the indices that are divisible by three are either all numbers
 * or all strings. Strings are sorted in byte order, as with strcmp().
 *
 * Examples:
 *
 *     sort_third([1, 2, 3]);             // [1, 2, 3]
 *     sort_third([5, 6, 3, 4, 8, 9, 2]); // [2, 6, 3, 4, 8, 9, 5]
 *
 * @param list<int|float|string> $values
 * @return list<int|float|string>
 */
function sort_third(array $values): array
{
    $count = count($values);

    $thirds = [];
    for ($i = 0; $i < $count; $i += 3) {
        $thirds[] = $values[$i];
    }

    usort(
        $thirds,
        static fn (int|float|string $a, int|float|string $b): int =>
            is_string($a) && is_string($b) ? strcmp($a, $b) : $a <=> $b
    );

    foreach ($thirds as $k => $value) {
        $values[3 * $k] = $value;
    }

    return $values;
}
