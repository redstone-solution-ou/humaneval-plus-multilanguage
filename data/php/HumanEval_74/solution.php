<?php

declare(strict_types=1);

/**
 * Accepts two lists of strings and returns the list whose strings have the
 * smaller total number of characters.
 *
 * If the two lists have the same number of characters, returns the first list.
 *
 * The strings are encoded in UTF-8 and may hold non-ASCII text. A character is
 * a Unicode code point, not a byte or a UTF-16 unit.
 *
 * Examples:
 *
 *     total_match([], []);                                             // []
 *     total_match(['hi', 'admin'], ['hI', 'Hi']);                      // ['hI', 'Hi']
 *     total_match(['hi', 'admin'], ['hi', 'hi', 'admin', 'project']);  // ['hi', 'admin']
 *     total_match(['hi', 'admin'], ['hI', 'hi', 'hi']);                // ['hI', 'hi', 'hi']
 *     total_match(['4'], ['1', '2', '3', '4', '5']);                   // ['4']
 *
 * @param list<string> $lst1
 * @param list<string> $lst2
 *
 * @return list<string>
 */
function total_match(array $lst1, array $lst2): array
{
    return count_characters($lst1) <= count_characters($lst2) ? $lst1 : $lst2;
}

/**
 * Returns the total number of Unicode code points in the strings of a list.
 *
 * @param list<string> $strings
 */
function count_characters(array $strings): int
{
    $total = 0;
    foreach ($strings as $string) {
        $total += mb_strlen($string, 'UTF-8');
    }

    return $total;
}
