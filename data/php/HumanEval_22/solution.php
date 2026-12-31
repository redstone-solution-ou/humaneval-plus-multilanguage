<?php

declare(strict_types=1);

/**
 * Filters the given list of arbitrary PHP values, keeping only the integers.
 *
 * The integers keep their original order, and the result is a list
 * (its keys are 0, 1, 2, ...). Only values of type int count as integers:
 * booleans, floats and numeric strings do not, and nested arrays are not searched.
 *
 * Examples:
 *
 *     filter_integers(['a', 3.14, 5]);
 *     // [5]
 *     filter_integers([1, 2, 3, 'abc', [], []]);
 *     // [1, 2, 3]
 *
 * @param list<mixed> $values
 * @return list<int>
 */
function filter_integers(array $values): array
{
    return array_values(array_filter($values, is_int(...)));
}
