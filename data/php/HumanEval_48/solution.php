<?php

declare(strict_types=1);

/**
 * Checks if the given string is a palindrome.
 *
 * The string is encoded in UTF-8, and it is compared character by character
 * (Unicode code points), not byte by byte.
 *
 * Examples:
 *
 *     is_palindrome('');      // true
 *     is_palindrome('aba');   // true
 *     is_palindrome('aaaaa'); // true
 *     is_palindrome('zbcd');  // false
 */
function is_palindrome(string $text): bool
{
    $chars = mb_str_split($text, 1, 'UTF-8');

    return $chars === array_reverse($chars);
}
