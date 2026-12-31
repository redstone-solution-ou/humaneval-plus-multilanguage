<?php

declare(strict_types=1);

/**
 * Returns the number of times the digit 7 appears in the non-negative integers
 * less than $n which are divisible by 11 or 13.
 *
 * Examples:
 *
 *     fizz_buzz(50); // 0
 *     fizz_buzz(78); // 2
 *     fizz_buzz(79); // 3
 *
 * @param int $n The exclusive upper bound.
 *
 * @return int The number of occurrences of the digit 7.
 */
function fizz_buzz(int $n): int
{
    $count = 0;
    for ($i = 0; $i < $n; $i++) {
        if ($i % 11 === 0 || $i % 13 === 0) {
            $count += substr_count((string) $i, "7");
        }
    }

    return $count;
}
