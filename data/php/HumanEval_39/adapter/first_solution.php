<?php

/**
 * Tells whether $n is prime, with a Miller-Rabin test that is deterministic for 64-bit integers.
 */
function is_prime(int $n): bool
{
    if ($n < 2) {
        return false;
    }

    $bases = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37];
    foreach ($bases as $p) {
        if ($n % $p === 0) {
            return $n === $p;
        }
    }

    $d = $n - 1;
    $s = 0;
    while ($d % 2 === 0) {
        $d = intdiv($d, 2);
        $s++;
    }

    $modulus = (string) $n;
    $minusOne = (string) ($n - 1);
    foreach ($bases as $a) {
        $x = bcpowmod((string) $a, (string) $d, $modulus, 0);
        if ($x === '1' || $x === $minusOne) {
            continue;
        }
        for ($r = 1; $r < $s; $r++) {
            $x = bcpowmod($x, '2', $modulus, 0);
            if ($x === $minusOne) {
                continue 2;
            }
        }
        return false;
    }

    return true;
}

/**
 * Returns the n-th number that is both a Fibonacci number and a prime number.
 *
 * Examples:
 *
 *     prime_fib(1); // 2
 *     prime_fib(2); // 3
 *     prime_fib(3); // 5
 *     prime_fib(4); // 13
 *     prime_fib(5); // 89
 *
 * @param int $n The 1-based position, small enough for the result to fit in an int (1 <= $n <= 12).
 *
 * @return int The n-th prime Fibonacci number.
 */
function prime_fib(int $n): int
{
    $a = 1;
    $b = 2;
    while (true) {
        if (is_prime($b)) {
            $n--;
            if ($n <= 0) {
                return $b;
            }
        }
        [$a, $b] = [$b, $a + $b];
    }
}
