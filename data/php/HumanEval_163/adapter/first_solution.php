<?php

/**
 * Given two positive integers $a and $b, returns the even digits between
 * $a and $b (inclusive), in ascending order.
 *
 * For example:
 * generate_integers(2, 8) => [2, 4, 6, 8]
 * generate_integers(8, 2) => [2, 4, 6, 8]
 * generate_integers(10, 14) => []
 *
 * @param int $a A positive integer.
 * @param int $b A positive integer.
 *
 * @return list<int> The even digits between $a and $b, in ascending order.
 */
function generate_integers(int $a, int $b): array
{
    $low = min($a, $b);
    $high = max($a, $b);

    return array_values(array_filter(
        [2, 4, 6, 8],
        static fn (int $digit): bool => $low <= $digit && $digit <= $high,
    ));
}
