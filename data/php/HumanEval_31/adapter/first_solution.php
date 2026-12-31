<?php

declare(strict_types=1);

/**
 * Returns true if the given number is prime, and false otherwise.
 *
 * Examples:
 *
 *     is_prime(6);     // false
 *     is_prime(101);   // true
 *     is_prime(11);    // true
 *     is_prime(13441); // true
 *     is_prime(61);    // true
 *     is_prime(4);     // false
 *     is_prime(1);     // false
 */
function is_prime(int $n): bool
{
    if ($n < 2) {
        return false;
    }
    if ($n < 4) {
        return true;
    }
    if ($n % 2 === 0 || $n % 3 === 0) {
        return false;
    }
    for ($i = 5; $i <= intdiv($n, $i); $i += 6) {
        if ($n % $i === 0 || $n % ($i + 2) === 0) {
            return false;
        }
    }
    return true;
}
