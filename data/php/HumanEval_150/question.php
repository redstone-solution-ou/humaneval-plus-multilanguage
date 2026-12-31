<?php

declare(strict_types=1);

/**
 * Returns $x if $n is a prime number, and $y otherwise.
 *
 * Examples:
 *
 *     x_or_y(7, 34, 12); // 34
 *     x_or_y(15, 8, 5);  // 5
 *
 * @param int $n The number to test for primality.
 * @param int $x The value to return when $n is prime.
 * @param int $y The value to return when $n is not prime.
 *
 * @return int
 */
function x_or_y(int $n, int $x, int $y): int
{
    throw new \LogicException("not implemented");
}
