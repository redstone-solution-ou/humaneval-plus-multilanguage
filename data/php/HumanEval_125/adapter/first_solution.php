<?php

/**
 * Splits a string of words into a list of words.
 *
 * - If the text contains a space, it is split on whitespace.
 * - If it contains no space but contains a comma, it is split on commas
 *   (any other whitespace, such as a newline, also separates words).
 * - Otherwise, the result is the number of lower-case letters that have an odd
 *   position in the alphabet, where 'a' is 0, 'b' is 1, ... and 'z' is 25.
 *
 * Consecutive separators count as one, and the list never contains empty strings.
 *
 * Examples:
 *
 *     split_words("Hello world!"); // ["Hello", "world!"]
 *     split_words("Hello,world!"); // ["Hello", "world!"]
 *     split_words("abcdef");       // 3
 *
 * @param string $txt The text to split, in UTF-8.
 *
 * @return list<string>|int The list of words, or the number of letters.
 */
function split_words(string $txt): array|int
{
    if (str_contains($txt, ' ')) {
        return preg_split('/\s+/u', $txt, -1, PREG_SPLIT_NO_EMPTY);
    }

    if (str_contains($txt, ',')) {
        return preg_split('/[\s,]+/u', $txt, -1, PREG_SPLIT_NO_EMPTY);
    }

    return preg_match_all('/[bdfhjlnprtvxz]/', $txt);
}
