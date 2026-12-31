<?php

declare(strict_types=1);

/**
 * Given a list of non-negative integers, returns a sorted copy of the list.
 *
 * The copy is sorted in ascending order if the sum of the first value and the
 * last value of the given list is odd, and in descending order if that sum is
 * even.
 *
 * Note:
 * - The given array must not be changed.
 *
 * Examples:
 * - sort_array([]) returns []
 * - sort_array([5]) returns [5]
 * - sort_array([2, 4, 3, 0, 1, 5]) returns [0, 1, 2, 3, 4, 5]
 * - sort_array([2, 4, 3, 0, 1, 5, 6]) returns [6, 5, 4, 3, 2, 1, 0]
 *
 * @param list<int> $array
 * @return list<int>
 */
function sort_array(array $array): array
{
    if ($array === []) {
        return [];
    }

    // Compare the parities instead of adding, so that large values cannot overflow.
    $first = $array[0];
    $last = $array[count($array) - 1];
    $sumIsOdd = (($first ^ $last) & 1) === 1;

    // $array is a by-value copy, so the caller's array stays unchanged.
    if ($sumIsOdd) {
        sort($array, SORT_NUMERIC);
    } else {
        rsort($array, SORT_NUMERIC);
    }

    return $array;
}
