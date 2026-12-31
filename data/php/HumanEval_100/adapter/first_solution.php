<?php

declare(strict_types=1);

/**
 * Given a positive integer $n, you have to make a pile of $n levels of stones.
 * The first level has $n stones.
 * The number of stones in the next level is:
 *   - the next odd number if $n is odd.
 *   - the next even number if $n is even.
 * Return the number of stones in each level in a list, where the element at
 * index $i represents the number of stones in level ($i + 1).
 *
 * Examples:
 *
 *     make_a_pile(3); // [3, 5, 7]
 *
 * @param int $n the number of levels, a positive integer
 *
 * @return list<int> the number of stones in each level
 */
function make_a_pile(int $n): array
{
    $pile = [];
    for ($i = 0; $i < $n; $i++) {
        $pile[] = $n + 2 * $i;
    }

    return $pile;
}
