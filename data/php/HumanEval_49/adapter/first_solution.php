<?php

/**
 * Returns 2^n modulo p (be aware of numerics: 2^n itself can be far too large for an int).
 *
 * Examples:
 *
 *     modp(3, 5);      // 3
 *     modp(1101, 101); // 2
 *     modp(0, 101);    // 1
 *     modp(3, 11);     // 8
 *     modp(100, 101);  // 1
 *
 * @param int $n the exponent, $n >= 0
 * @param int $p the modulus, $p >= 1
 *
 * @return int the remainder of 2^n divided by p
 */
function modp(int $n, int $p): int
{
    return (int) bcpowmod("2", (string) $n, (string) $p, 0);
}
