<?php

declare(strict_types=1);

/**
 * Given a string, find out how many distinct characters (regardless of case) it consists of.
 *
 * The string is encoded in UTF-8. A character is a Unicode code point, not a byte.
 * To ignore case, the whole string is converted to lowercase with the full Unicode
 * case mapping, and the distinct code points of the lowercase string are counted.
 *
 * Examples:
 *
 *     count_distinct_characters("xyzXYZ"); // 3
 *     count_distinct_characters("Jerry");  // 4
 *
 * @param string $string The UTF-8 string to examine.
 * @return int The number of distinct characters, ignoring case.
 */
function count_distinct_characters(string $string): int
{
    $lower = mb_strtolower($string, 'UTF-8');

    return count(array_flip(mb_str_split($lower, 1, 'UTF-8')));
}
