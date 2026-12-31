<?php

declare(strict_types=1);

/**
 * Returns the number of ways to choose 3 items out of $m.
 */
function choose_three(int $m): int
{
    return $m < 3 ? 0 : intdiv($m * ($m - 1) * ($m - 2), 6);
}

/**
 * You are given a positive integer $n. Consider the integer array $a of length $n,
 * indexed from 1, where $a[$i] = $i * $i - $i + 1 for each $i (1 ≤ $i ≤ $n).
 *
 * Return the number of triples ($a[$i], $a[$j], $a[$k]) where $i < $j < $k
 * and $a[$i] + $a[$j] + $a[$k] is a multiple of 3.
 *
 * Example:
 *
 *     get_max_triples(5); // 1
 *
 * Explanation: the values of $a are [1, 3, 7, 13, 21].
 * The only valid triple is (1, 7, 13).
 *
 * @param int $n the length of the array, a positive integer
 * @return int the number of valid triples
 */
function get_max_triples(int $n): int
{
    // $a[$i] is a multiple of 3 when $i % 3 === 2, and is 1 modulo 3 otherwise.
    // A sum of three values is a multiple of 3 only when all remainders are equal.
    $zeros = intdiv($n + 1, 3);
    $ones = $n - $zeros;

    return choose_three($zeros) + choose_three($ones);
}
