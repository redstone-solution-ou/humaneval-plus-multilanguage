<?php

declare(strict_types=1);

/**
 * Counts the ones in the binary representation of the absolute value of $n.
 */
function count_ones(int $n): int
{
    // -PHP_INT_MIN does not fit in an int; its absolute value is 2^63.
    if ($n === PHP_INT_MIN) {
        return 1;
    }

    return substr_count(decbin($n < 0 ? -$n : $n), '1');
}

/**
 * Sorts an array of integers in ascending order of the number of ones in
 * their binary representation. Integers with the same number of ones are
 * sorted by their decimal value, in ascending order.
 *
 * For a negative integer, count the ones in the binary representation of its
 * absolute value (for example, -5 has two ones, like 5).
 *
 * The result is a new list, with consecutive keys that start at 0.
 *
 * Examples:
 *
 *     sort_array([1, 5, 2, 3, 4]);      // [1, 2, 4, 3, 5]
 *     sort_array([-2, -3, -4, -5, -6]); // [-4, -2, -6, -5, -3]
 *     sort_array([1, 0, 2, 3, 4]);      // [0, 1, 2, 4, 3]
 *
 * @param list<int> $arr
 * @return list<int>
 */
function sort_array(array $arr): array
{
    usort(
        $arr,
        fn (int $a, int $b): int => [count_ones($a), $a] <=> [count_ones($b), $b]
    );

    return $arr;
}
