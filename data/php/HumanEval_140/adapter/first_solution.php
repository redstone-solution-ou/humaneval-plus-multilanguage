<?php

/**
 * Replaces the spaces of a string.
 *
 * Each space is replaced with an underscore, but a run of more than
 * 2 consecutive spaces is replaced as a whole with a single "-".
 *
 * The text is a UTF-8 string that may hold non-ASCII text: a character is a
 * Unicode code point, not a byte. A space is the character U+0020 only, and
 * all other characters are kept unchanged.
 *
 * Examples:
 *
 *     fix_spaces("Example") === "Example"
 *     fix_spaces("Example 1") === "Example_1"
 *     fix_spaces(" Example 2") === "_Example_2"
 *     fix_spaces(" Example   3") === "_Example-3"
 *
 * @param string $text the text to convert, in UTF-8
 * @return string the text with its spaces replaced
 */
function fix_spaces(string $text): string
{
    // The byte 0x20 never occurs inside a multibyte UTF-8 sequence,
    // so replacing it at the byte level is safe.
    $text = preg_replace('/ {3,}/', '-', $text);

    return str_replace(' ', '_', $text);
}
