<?php

declare(strict_types=1);

/**
 * The Fib4 number sequence is a sequence similar to the Fibonacci sequence that is defined as follows:
 *
 *     fib4(0) -> 0
 *     fib4(1) -> 0
 *     fib4(2) -> 2
 *     fib4(3) -> 0
 *     fib4(n) -> fib4(n-1) + fib4(n-2) + fib4(n-3) + fib4(n-4)
 *
 * Efficiently computes the n-th element of the Fib4 number sequence. Do not use recursion.
 *
 * The result can exceed PHP_INT_MAX, so it is returned as an arbitrary-precision
 * \BcMath\Number that holds an integer.
 *
 * Examples:
 *
 *     echo fib4(5); // 4
 *     echo fib4(6); // 8
 *     echo fib4(7); // 14
 *
 * @param int $n The index of the element (n >= 0).
 *
 * @return \BcMath\Number The n-th element of the sequence.
 */
function fib4(int $n): \BcMath\Number
{
    $a = new \BcMath\Number(0);
    $b = new \BcMath\Number(0);
    $c = new \BcMath\Number(2);
    $d = new \BcMath\Number(0);

    for ($i = 0; $i < $n; $i++) {
        [$a, $b, $c, $d] = [$b, $c, $d, $a + $b + $c + $d];
    }

    return $a;
}
