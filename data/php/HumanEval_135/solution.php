<?php

declare(strict_types=1);

/**
 * Returns the largest index of an element which is not greater than or equal
 * to the element immediately preceding it. If no such element exists, returns -1.
 * The given array will not contain duplicate values.
 *
 * Examples:
 *
 *     can_arrange([1, 2, 4, 3, 5]) === 3
 *     can_arrange([1, 2, 3]) === -1
 *
 * @param list<int|float> $arr
 * @return int
 */
function can_arrange(array $arr): int
{
    for ($i = count($arr) - 1; $i > 0; $i--) {
        if ($arr[$i] < $arr[$i - 1]) {
            return $i;
        }
    }

    return -1;
}
