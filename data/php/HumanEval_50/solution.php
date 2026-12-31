<?php

declare(strict_types=1);

/**
 * Returns the encoded string, obtained by shifting every character by 5 in the alphabet.
 *
 * A character is a Unicode code point of the UTF-8 string, not a byte.
 * Each character with code point c becomes the lowercase letter at the
 * 0-based position (c + 5 - 97) modulo 26 in the alphabet "a" to "z".
 */
function encode_shift(string $s): string
{
    $result = '';
    foreach (mb_str_split($s, 1, 'UTF-8') as $ch) {
        $result .= chr((mb_ord($ch, 'UTF-8') + 5 - ord('a') + 104) % 26 + ord('a'));
    }

    return $result;
}

/**
 * Takes a string encoded with encode_shift() and returns the decoded string.
 *
 * The string is in UTF-8, and a character is a Unicode code point, not a byte.
 * The result has exactly one lowercase letter ("a" to "z") for each character
 * of the input.
 *
 * The input may also hold characters outside "a" to "z". The same rule applies
 * to every character: the one with code point c becomes the letter at the
 * 0-based position (c - 5 - 97) modulo 26 in the alphabet, where the modulo is
 * always in the range 0 to 25, even when c - 5 - 97 is negative.
 *
 * Examples:
 *     decode_shift("fgh") === "abc"
 *     decode_shift("abc") === "vwx"
 *     decode_shift("A") === "p"
 *     decode_shift("\u{e9}") === "b"
 *
 * @param string $s the encoded string, in UTF-8
 * @return string the decoded string
 */
function decode_shift(string $s): string
{
    $result = '';
    foreach (mb_str_split($s, 1, 'UTF-8') as $ch) {
        // The % operator of PHP keeps the sign of the dividend, so normalize it.
        $position = (mb_ord($ch, 'UTF-8') - 5 - ord('a')) % 26;
        if ($position < 0) {
            $position += 26;
        }
        $result .= chr($position + ord('a'));
    }

    return $result;
}
