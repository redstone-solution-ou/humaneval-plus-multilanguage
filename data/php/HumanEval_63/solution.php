<?php

declare(strict_types=1);

/**
 * The FibFib number sequence is a sequence similar to the Fibonacci sequence
 * that is defined as follows:
 *
 *     fibfib(0) == 0
 *     fibfib(1) == 0
 *     fibfib(2) == 1
 *     fibfib(n) == fibfib(n-1) + fibfib(n-2) + fibfib(n-3)
 *
 * Write a function to efficiently compute the n-th element of the FibFib
 * number sequence. The result can exceed the range of int, so it is returned
 * as an arbitrary-precision integer (a \BcMath\Number with scale 0).
 *
 * Examples:
 *
 *     echo fibfib(1); // 0
 *     echo fibfib(5); // 4
 *     echo fibfib(8); // 24
 *
 * @param int $n The index of the element, n >= 0.
 *
 * @return \BcMath\Number The n-th element of the sequence.
 */
function fibfib(int $n): \BcMath\Number
{
    $a = new \BcMath\Number(0);
    $b = new \BcMath\Number(0);
    $c = new \BcMath\Number(1);

    for ($i = 0; $i < $n; $i++) {
        $next = $a + $b + $c;
        $a = $b;
        $b = $c;
        $c = $next;
    }

    return $a;
}
