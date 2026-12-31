<?php

/**
 * Splits a string of words into a list of words.
 *
 * - If the text contains whitespace, it is split on whitespace.
 * - Otherwise, if the text contains a comma ',', it is split on commas.
 * - Otherwise, the result is the number of lower-case letters that have an odd
 *   order in the alphabet, where 'a' is 0, 'b' is 1, ... and 'z' is 25.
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
    // A run of separators counts as one separator: the list holds no empty
    // word, with whitespace and with commas alike.
    $space = '\s\x{1c}-\x{1f}\x{85}\x{a0}\x{1680}\x{2000}-\x{200a}\x{2028}\x{2029}\x{202f}\x{205f}\x{3000}';

    if (preg_match('/[ \n\r\t]/', $txt) === 1) {
        return preg_split('/[' . $space . ']+/u', $txt, -1, PREG_SPLIT_NO_EMPTY);
    }

    if (str_contains($txt, ',')) {
        return preg_split('/[,' . $space . ']+/u', $txt, -1, PREG_SPLIT_NO_EMPTY);
    }

    $count = 0;
    preg_match_all('/\p{Ll}/u', $txt, $matches);
    foreach ($matches[0] as $letter) {
        if ((mb_ord($letter, 'UTF-8') - mb_ord('a', 'UTF-8')) % 2 !== 0) {
            $count++;
        }
    }

    return $count;
}
