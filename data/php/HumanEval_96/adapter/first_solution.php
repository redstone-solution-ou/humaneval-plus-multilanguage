<?php

declare(strict_types=1);

/**
 * Returns all the prime numbers that are strictly less than $n, in ascending order.
 *
 * Examples:
 *
 *     count_up_to(5);  // [2, 3]
 *     count_up_to(11); // [2, 3, 5, 7]
 *     count_up_to(0);  // []
 *     count_up_to(20); // [2, 3, 5, 7, 11, 13, 17, 19]
 *     count_up_to(1);  // []
 *     count_up_to(18); // [2, 3, 5, 7, 11, 13, 17]
 *
 * @param int $n a non-negative integer
 *
 * @return list<int> the primes less than $n
 */
function count_up_to(int $n): array
{
    if ($n <= 2) {
        return [];
    }

    $isPrime = array_fill(0, $n, true);
    $primes = [];
    for ($i = 2; $i < $n; $i++) {
        if (!$isPrime[$i]) {
            continue;
        }
        $primes[] = $i;
        for ($j = $i * $i; $j < $n; $j += $i) {
            $isPrime[$j] = false;
        }
    }

    return $primes;
}
