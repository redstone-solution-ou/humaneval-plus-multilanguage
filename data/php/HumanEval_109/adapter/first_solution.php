<?php

declare(strict_types=1);

/**
 * Determines whether an array can be sorted using only right shifts.
 *
 * The array $arr holds N integers in random order. The task is to determine
 * whether it is possible to get an array sorted in non-decreasing order by
 * performing the following operation on it any number of times (including zero):
 * a right shift.
 *
 * One right shift moves every element of the array by one position to the
 * right. The last element of the array moves to the starting position, i.e.
 * index 0.
 *
 * Returns true if the sorted array can be obtained this way, false otherwise.
 * If the given array is empty, returns true.
 *
 * Note: the given array is guaranteed to have unique elements.
 *
 * Examples:
 *
 *     move_one_ball([3, 4, 5, 1, 2]); // true
 *     // Explanation: by performing 2 right shifts, non-decreasing order can
 *     // be achieved for the given array.
 *
 *     move_one_ball([3, 5, 4, 1, 2]); // false
 *     // Explanation: it is not possible to get non-decreasing order for the
 *     // given array by performing any number of right shifts.
 *
 * @param list<int> $arr
 * @return bool
 */
function move_one_ball(array $arr): bool
{
    // A rotation of a sorted array has at most one descent, counted cyclically.
    $n = count($arr);
    $descents = 0;
    for ($i = 0; $i < $n; $i++) {
        if ($arr[$i] > $arr[($i + 1) % $n]) {
            $descents++;
        }
    }

    return $descents <= 1;
}
