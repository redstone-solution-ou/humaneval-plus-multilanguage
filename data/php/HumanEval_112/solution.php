<?php

declare(strict_types=1);

/**
 * Deletes from $s every character that also occurs in $c, then checks whether
 * the resulting string is a palindrome.
 *
 * A string is called a palindrome if it reads the same backward as forward.
 * The strings are encoded in UTF-8, and a character is a Unicode code point.
 *
 * Examples:
 *
 *     reverse_delete("abcde", "ae");     // ["bcd", false]
 *     reverse_delete("abcdef", "b");     // ["acdef", false]
 *     reverse_delete("abcdedcba", "ab"); // ["cdedc", true]
 *
 * @param string $s the string to delete characters from
 * @param string $c the characters to delete
 *
 * @return array{string, bool} the resulting string, and whether it is a palindrome
 */
function reverse_delete(string $s, string $c): array
{
    $kept = array_diff(mb_str_split($s, 1, "UTF-8"), mb_str_split($c, 1, "UTF-8"));
    $result = implode("", $kept);

    return [$result, $result === implode("", array_reverse($kept))];
}
