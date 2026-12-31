<?php

declare(strict_types=1);

/**
 * Tells whether $n is a prime number.
 */
function is_prime(int $n): bool
{
    if ($n < 2) {
        return false;
    }
    if ($n % 2 === 0) {
        return $n === 2;
    }
    for ($d = 3; $d * $d <= $n; $d += 2) {
        if ($n % $d === 0) {
            return false;
        }
    }

    return true;
}

/**
 * You are given two intervals, where each interval is a pair of integers.
 * For example, $interval = [$start, $end] = [1, 2].
 *
 * The given intervals are closed, which means that the interval [$start, $end]
 * includes both $start and $end.
 * For each given interval, it is assumed that its start is less than or equal
 * to its end.
 *
 * Your task is to determine whether the length of the intersection of these
 * two intervals is a prime number.
 * For example, the intersection of the intervals [1, 3] and [2, 4] is [2, 3],
 * whose length is 1, which is not a prime number.
 *
 * If the length of the intersection is a prime number, return "YES",
 * otherwise, return "NO".
 * If the two intervals don't intersect, return "NO".
 *
 * Examples:
 *
 *     intersection([1, 2], [2, 3]);     // "NO"
 *     intersection([-1, 1], [0, 4]);    // "NO"
 *     intersection([-3, -1], [-5, 5]);  // "YES"
 *
 * @param array{int, int} $interval1 The first interval, as [start, end]
 * @param array{int, int} $interval2 The second interval, as [start, end]
 *
 * @return string "YES" or "NO"
 */
function intersection(array $interval1, array $interval2): string
{
    [$start1, $end1] = $interval1;
    [$start2, $end2] = $interval2;

    // The length is negative when the intervals don't intersect.
    $length = min($end1, $end2) - max($start1, $start2);

    return is_prime($length) ? "YES" : "NO";
}
