<?php

declare(strict_types=1);

/**
 * Converts a number in decimal form to binary format.
 *
 * The function returns a string in which each character represents a binary
 * digit: '0' or '1'. There is an extra couple of characters 'db' at the
 * beginning and at the end of the string. The extra characters are there to
 * help with the format.
 *
 * Examples:
 *
 *     decimal_to_binary(new \BcMath\Number(15)); // returns "db1111db"
 *     decimal_to_binary(new \BcMath\Number(32)); // returns "db100000db"
 *
 * @param \BcMath\Number $decimal A non-negative integer, which can exceed PHP_INT_MAX.
 *
 * @return string The binary digits of the number, between "db" and "db".
 */
function decimal_to_binary(\BcMath\Number $decimal): string
{
    $digits = '';
    do {
        [$decimal, $bit] = $decimal->divmod(2);
        $digits = $bit . $digits;
    } while ($decimal > 0);

    return 'db' . $digits . 'db';
}
