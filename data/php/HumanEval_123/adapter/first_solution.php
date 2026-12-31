<?php

declare(strict_types=1);

/**
 * Given a positive integer $n, return a sorted list that has the odd numbers in its Collatz sequence.
 *
 * The Collatz conjecture is a conjecture in mathematics that concerns a sequence defined
 * as follows: start with any positive integer n. Then each term is obtained from the
 * previous term as follows: if the previous term is even, the next term is one half of
 * the previous term. If the previous term is odd, the next term is 3 times the previous
 * term plus 1. The conjecture is that no matter what value of n, the sequence will always reach 1.
 *
 * The integers can exceed PHP_INT_MAX, so $n and the items of the result are decimal
 * strings, in the format of the bcmath functions (no sign, no leading zeros, no decimal point).
 *
 * Note:
 *   1. Collatz(1) is ['1'].
 *   2. The returned list is sorted in increasing numeric order.
 *
 * For example:
 * get_odd_collatz('5') returns ['1', '5']
 * // The Collatz sequence for 5 is [5, 16, 8, 4, 2, 1], so the odd numbers are only 1 and 5.
 *
 * @param numeric-string $n
 * @return list<numeric-string>
 */
function get_odd_collatz(string $n): array
{
    $odds = ['1'];
    while ($n !== '1') {
        if (bcmod($n, '2', 0) === '1') {
            $odds[] = $n;
            $n = bcadd(bcmul($n, '3', 0), '1', 0);
        } else {
            $n = bcdiv($n, '2', 0);
        }
    }

    usort($odds, static fn (string $a, string $b): int => bccomp($a, $b, 0));

    return $odds;
}
