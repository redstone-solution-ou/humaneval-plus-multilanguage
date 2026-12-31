<?php

declare(strict_types=1);

/**
 * Swaps the case of every letter of a string, or reverses a string without letters.
 *
 * Each letter of $s changes from lower case to upper case or vice versa, and
 * every other character stays as it is. If $s contains no letters at all, the
 * result is $s with its characters in reverse order.
 *
 * The string is encoded in UTF-8, and a character is a Unicode code point, not
 * a byte or a UTF-16 unit. A letter is any character of the Unicode category L:
 * - An upper case letter (Lu) or a lower case letter (Ll) is converted on its
 *   own, regardless of its neighbours, with the full Unicode case mapping,
 *   which may give several characters (for example, "ß" becomes "SS").
 * - Any other letter (for example, "中" or the title case letter "ǅ") stays as
 *   it is, but it still counts as a letter, so the string is not reversed.
 *
 * Examples:
 *
 *     solve('1234'); // '4321'
 *     solve('ab');   // 'AB'
 *     solve('#a@C'); // '#A@c'
 *
 * @param string $s The input string, in valid UTF-8.
 *
 * @return string The resulting string, in UTF-8.
 */
function solve(string $s): string
{
    $result = '';
    $hasLetter = false;
    $chars = mb_str_split($s, 1, 'UTF-8');

    foreach ($chars as $char) {
        if (preg_match('/^\p{L}/u', $char) === 1) {
            $hasLetter = true;
        }

        if (preg_match('/^\p{Lu}/u', $char) === 1) {
            $result .= mb_strtolower($char, 'UTF-8');
        } elseif (preg_match('/^\p{Ll}/u', $char) === 1) {
            $result .= mb_strtoupper($char, 'UTF-8');
        } else {
            $result .= $char;
        }
    }

    return $hasLetter ? $result : implode('', array_reverse($chars));
}
