<?php

declare(strict_types=1);

/**
 * Returns the n-th Fibonacci number.
 *
 * Examples:
 *
 *     fib(10); // 55
 *     fib(1);  // 1
 *     fib(8);  // 21
 */
function fib(int $n): int
{
    if ($n <= 0) {
        return 0;
    }

    $previous = 0;
    $current = 1;
    for ($i = 1; $i < $n; $i++) {
        [$previous, $current] = [$current, $previous + $current];
    }

    return $current;
}
