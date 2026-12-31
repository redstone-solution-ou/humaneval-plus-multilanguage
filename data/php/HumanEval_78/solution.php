<?php

declare(strict_types=1);

/**
 * Counts the hexadecimal digits of a number that are primes.
 *
 * The number is given as a string of hexadecimal digits. A prime number, or a
 * prime, is a natural number greater than 1 that is not a product of two
 * smaller natural numbers.
 *
 * Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
 * Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
 * So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).
 *
 * Note: you may assume that the input is always correct or an empty string,
 * and that the symbols A, B, C, D, E, F are always uppercase.
 *
 * Examples:
 *
 *     hex_key("AB");               // 1
 *     hex_key("1077E");            // 2
 *     hex_key("ABED1A33");         // 4
 *     hex_key("123456789ABCDEF0"); // 6
 *     hex_key("2020");             // 2
 *
 * @param string $num The hexadecimal number, possibly empty.
 *
 * @return int The number of digits that are primes.
 */
function hex_key(string $num): int
{
    $others = str_replace(['2', '3', '5', '7', 'B', 'D'], '', $num);

    return strlen($num) - strlen($others);
}
