<?php

declare(strict_types=1);

/**
 * Given a positive integer $n, returns the number of even and the number of odd
 * integer palindromes that fall within the range from 1 to $n, inclusive.
 *
 * Example 1:
 *
 *     even_odd_palindrome(3) returns [1, 2]
 *
 *     The integer palindromes are 1, 2, 3. One of them is even, and two of
 *     them are odd.
 *
 * Example 2:
 *
 *     even_odd_palindrome(12) returns [4, 6]
 *
 *     The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them
 *     are even, and six of them are odd.
 *
 * Notes:
 *   1. 1 <= $n <= 10^3
 *   2. The returned array has the number of even palindromes first, then the
 *      number of odd palindromes.
 *
 * @param int $n
 * @return array{int, int}
 */
function even_odd_palindrome(int $n): array
{
    $even = 0;
    $odd = 0;

    for ($i = 1; $i <= $n; $i++) {
        $digits = (string) $i;
        if ($digits !== strrev($digits)) {
            continue;
        }
        if ($i % 2 === 0) {
            $even++;
        } else {
            $odd++;
        }
    }

    return [$even, $odd];
}
