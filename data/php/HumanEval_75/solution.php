<?php

declare(strict_types=1);

/**
 * Tells whether the given number is the product of exactly 3 prime numbers.
 *
 * The primes do not have to be distinct (for example, 8 = 2 * 2 * 2 counts).
 * The number $a is less than 100. It can be zero or negative, and the result
 * is then false.
 *
 * Example:
 *
 *     is_multiply_prime(30); // true, because 30 = 2 * 3 * 5
 *
 * @param int $a the number to check, less than 100
 *
 * @return bool true if $a is the product of 3 primes, false otherwise
 */
function is_multiply_prime(int $a): bool
{
    if ($a < 2) {
        return false;
    }

    $count = 0;
    for ($p = 2; $p * $p <= $a; $p++) {
        while ($a % $p === 0) {
            $a = intdiv($a, $p);
            $count++;
        }
    }
    if ($a > 1) {
        $count++;
    }

    return $count === 3;
}
