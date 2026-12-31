<?php

declare(strict_types=1);

/**
 * Returns the sum of the signed digits of an integer: the first digit of a
 * negative number is negative.
 */
function signed_digit_sum(int $number): int
{
    // Work on the decimal text, so that PHP_INT_MIN needs no negation.
    $digits = array_map(intval(...), str_split(ltrim((string) $number, '-')));
    $sum = array_sum($digits);

    return $number < 0 ? $sum - 2 * $digits[0] : $sum;
}

/**
 * Returns the number of elements of an array of integers whose sum of digits
 * is greater than 0.
 *
 * If a number is negative, then its first signed digit is negative:
 * for example, -123 has the signed digits -1, 2 and 3.
 *
 * Examples:
 *
 *     count_nums([]);            // 0
 *     count_nums([-1, 11, -11]); // 1
 *     count_nums([1, 1, 2]);     // 3
 *
 * @param list<int> $numbers
 */
function count_nums(array $numbers): int
{
    $count = 0;
    foreach ($numbers as $number) {
        if (signed_digit_sum($number) > 0) {
            $count++;
        }
    }

    return $count;
}
