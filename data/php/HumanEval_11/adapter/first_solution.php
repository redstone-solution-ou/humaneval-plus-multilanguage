<?php

declare(strict_types=1);

/**
 * Performs a binary XOR on two strings of equal length that consist only of
 * the characters "0" and "1", and returns the result as a string as well.
 *
 * Example:
 *
 *     string_xor("010", "110"); // "100"
 *
 * @param string $a a string of 0s and 1s
 * @param string $b a string of 0s and 1s
 *
 * @return string the XOR of $a and $b, character by character
 */
function string_xor(string $a, string $b): string
{
    $length = min(strlen($a), strlen($b));
    $result = '';
    for ($i = 0; $i < $length; $i++) {
        $result .= $a[$i] === $b[$i] ? '0' : '1';
    }

    return $result;
}
