<?php

declare(strict_types=1);

/**
 * For a given number $n, find the largest number that divides $n evenly, smaller than $n.
 *
 * Example:
 *
 *     largest_divisor(15); // 5
 *
 * @param int $n an integer greater than 1
 *
 * @return int the largest divisor of $n that is smaller than $n
 */
function largest_divisor(int $n): int
{
    // The largest proper divisor is $n divided by its smallest prime factor.
    for ($i = 2; $i <= intdiv($n, $i); $i++) {
        if ($n % $i === 0) {
            return intdiv($n, $i);
        }
    }

    return 1;
}
