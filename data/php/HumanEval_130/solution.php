<?php

declare(strict_types=1);

/**
 * Everyone knows the Fibonacci sequence, it was studied deeply by mathematicians
 * in the last couple of centuries. However, what people don't know is the
 * Tribonacci sequence.
 *
 * The Tribonacci sequence is defined by the recurrence:
 *   tri(1) = 3
 *   tri(n) = 1 + n / 2, if n is even.
 *   tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.
 *
 * For example:
 *   tri(2) = 1 + (2 / 2) = 2
 *   tri(4) = 3
 *   tri(3) = tri(2) + tri(1) + tri(4)
 *          = 2 + 3 + 3 = 8
 *
 * You are given a non-negative integer $n. Return a list of the first $n + 1
 * numbers of the Tribonacci sequence, as floats.
 *
 * Example:
 *   tri(3) returns [1.0, 3.0, 2.0, 8.0]
 *
 * @param int $n a non-negative integer
 * @return list<float> the numbers of the sequence at the indexes 0 to $n
 */
function tri(int $n): array
{
    $sequence = [];
    for ($i = 0; $i <= $n; $i++) {
        if ($i === 1) {
            $sequence[] = 3.0;
        } elseif ($i % 2 === 0) {
            $sequence[] = 1.0 + $i / 2;
        } else {
            // The next number has an even index, so the direct formula gives it.
            $next = 1.0 + ($i + 1) / 2;
            $sequence[] = $sequence[$i - 1] + $sequence[$i - 2] + $next;
        }
    }

    return $sequence;
}
