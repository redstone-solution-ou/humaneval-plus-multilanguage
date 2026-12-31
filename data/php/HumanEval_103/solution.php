<?php

declare(strict_types=1);

/**
 * You are given two positive integers $n and $m, and your task is to compute the
 * average of the integers from $n through $m (including $n and $m).
 * Round the answer to the nearest integer (a tie rounds to the even integer)
 * and convert that to a binary string with the prefix "0b".
 * If $n is greater than $m, return -1.
 *
 * Examples:
 * rounded_avg(1, 5) => "0b11"
 * rounded_avg(7, 5) => -1
 * rounded_avg(10, 20) => "0b1111"
 * rounded_avg(20, 33) => "0b11010"
 */
function rounded_avg(int $n, int $m): string|int
{
    if ($n > $m) {
        return -1;
    }

    // The average of consecutive integers is the midpoint of the two ends.
    $sum = $n + $m;
    $average = intdiv($sum, 2);

    // An odd sum is a tie: round it to the even neighbour.
    if ($sum % 2 === 1 && $average % 2 === 1) {
        $average++;
    }

    return '0b' . decbin($average);
}
