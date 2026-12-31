<?php

declare(strict_types=1);

/**
 * Given an array $arr of integers, find the minimum number of elements that
 * need to be changed to make the array palindromic. A palindromic array is an
 * array that is read the same backwards and forwards. In one change, you can
 * change one element to any other element.
 *
 * For example:
 *
 *     smallest_change([1, 2, 3, 5, 4, 7, 9, 6]) === 4
 *     smallest_change([1, 2, 3, 4, 3, 2, 2]) === 1
 *     smallest_change([1, 2, 3, 2, 1]) === 0
 *
 * @param list<int> $arr
 */
function smallest_change(array $arr): int
{
    $changes = 0;
    for ($i = 0, $j = count($arr) - 1; $i < $j; $i++, $j--) {
        if ($arr[$i] !== $arr[$j]) {
            $changes++;
        }
    }

    return $changes;
}
