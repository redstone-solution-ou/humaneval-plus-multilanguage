<?php

/**
 * Returns the biggest even integer in the range [$x, $y], both ends included.
 *
 * If there is no such number, the function returns -1.
 *
 * Examples:
 *
 *     choose_num(12, 15); // 14
 *     choose_num(13, 12); // -1
 *
 * @param int $x The lower bound of the range, a positive integer.
 * @param int $y The upper bound of the range, a positive integer.
 *
 * @return int The biggest even integer in the range, or -1 if there is none.
 */
function choose_num(int $x, int $y): int
{
    $candidate = $y % 2 === 0 ? $y : $y - 1;

    return $candidate >= $x ? $candidate : -1;
}
