<?php

/**
 * Returns the prime factors of the given integer, ordered from smallest to largest.
 *
 * Each factor is listed as many times as it appears in the factorization.
 * The input number is equal to the product of all the factors.
 *
 * Examples:
 *
 *     factorize(8);  // [2, 2, 2]
 *     factorize(25); // [5, 5]
 *     factorize(70); // [2, 5, 7]
 *
 * @param int $n the integer to factorize
 *
 * @return list<int> the prime factors of $n, in ascending order
 */
function factorize(int $n): array
{
    $factors = [];
    for ($divisor = 2; $divisor <= intdiv($n, $divisor); $divisor++) {
        while ($n % $divisor === 0) {
            $factors[] = $divisor;
            $n = intdiv($n, $divisor);
        }
    }
    if ($n > 1) {
        $factors[] = $n;
    }

    return $factors;
}
