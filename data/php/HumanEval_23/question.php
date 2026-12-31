<?php

declare(strict_types=1);

/**
 * Returns the length of the given string.
 *
 * The string is encoded in UTF-8. Its length is the number of its characters,
 * where a character is a Unicode code point (not a byte or a UTF-16 unit).
 *
 * Examples:
 *
 *     string_length("");    // 0
 *     string_length("abc"); // 3
 *
 * @param string $string a UTF-8 string
 * @return int the number of Unicode code points in the string
 */
function string_length(string $string): int
{
    throw new \LogicException("not implemented");
}
