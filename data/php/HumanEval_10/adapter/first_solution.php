<?php

declare(strict_types=1);

/**
 * Tests whether the given string is a palindrome.
 */
function is_palindrome(string $string): bool
{
    return $string === implode('', array_reverse(mb_str_split($string, 1, 'UTF-8')));
}

/**
 * Finds the shortest palindrome that begins with the supplied string.
 *
 * The strings are in UTF-8, and a palindrome is a sequence of characters, not of bytes.
 *
 * The idea of the algorithm is simple:
 * - Find the longest suffix of the supplied string that is a palindrome.
 * - Append to the end of the string the reverse of the prefix that comes before the palindromic suffix.
 *
 * Examples:
 *
 *     make_palindrome('');     // ''
 *     make_palindrome('cat');  // 'catac'
 *     make_palindrome('cata'); // 'catac'
 */
function make_palindrome(string $string): string
{
    $chars = mb_str_split($string, 1, 'UTF-8');
    $length = count($chars);

    for ($start = 0; $start < $length; $start++) {
        if (is_palindrome(implode('', array_slice($chars, $start)))) {
            return $string . implode('', array_reverse(array_slice($chars, 0, $start)));
        }
    }

    return '';
}
