<?php

/**
 * Returns the largest prime factor of $n.
 *
 * Assumes that $n > 1 and that $n is not a prime.
 *
 * Examples:
 *
 *     largest_prime_factor(13195); // 29
 *     largest_prime_factor(2048);  // 2
 *
 * @param int $n A composite integer greater than 1.
 *
 * @return int The largest prime factor of $n.
 */
function largest_prime_factor(int $n): int
{
    $largest = 1;

    for ($factor = 2; $factor <= intdiv($n, $factor); $factor++) {
        while ($n % $factor === 0) {
            $largest = $factor;
            $n = intdiv($n, $factor);
        }
    }

    // What remains above 1 is a prime that is not smaller than the factors found.
    return $n > 1 ? $n : $largest;
}
