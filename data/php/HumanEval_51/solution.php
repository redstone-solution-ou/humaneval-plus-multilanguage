<?php

declare(strict_types=1);

/**
 * Returns the given string without its vowels (a, e, i, o, u, in lower or upper case).
 *
 * Examples:
 *
 *     remove_vowels("");                 // ""
 *     remove_vowels("abcdef\nghijklm");  // "bcdf\nghjklm"
 *     remove_vowels("abcdef");           // "bcdf"
 *     remove_vowels("aaaaa");            // ""
 *     remove_vowels("aaBAA");            // "B"
 *     remove_vowels("zbcd");             // "zbcd"
 *
 * @param string $text The text to filter, in UTF-8.
 *
 * @return string The text without vowels.
 */
function remove_vowels(string $text): string
{
    // The vowels are ASCII, so a byte-wise replacement is safe in UTF-8.
    return str_replace(["a", "e", "i", "o", "u", "A", "E", "I", "O", "U"], "", $text);
}
