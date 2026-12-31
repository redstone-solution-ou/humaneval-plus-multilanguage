<?php

/**
 * Given a positive integer $n, return the count of the $n-digit positive
 * integers that start or end with 1.
 *
 * The count can exceed PHP_INT_MAX, so it is returned as a string of decimal
 * digits, without leading zeros, sign or decimal point (the format of the
 * integers of bcmath).
 *
 * @param int $n the number of digits, at least 1
 * @return numeric-string the count, in base 10
 */
function starts_one_ends(int $n): string
{
    if ($n === 1) {
        return "1";
    }

    // Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
    // The total is 18 * 10^(n-2).
    return "18" . str_repeat("0", $n - 2);
}
