<?php

declare(strict_types=1);

/**
 * Returns the list of all non-empty prefixes of the input string, from the
 * shortest to the longest.
 *
 * The string is encoded in UTF-8. A character is a Unicode code point, not a
 * byte: each prefix is one code point longer than the previous one.
 *
 * Examples:
 *
 *     all_prefixes("abc"); // ["a", "ab", "abc"]
 *
 * @param string $string The input string, in UTF-8.
 *
 * @return list<string> The prefixes, from the shortest to the longest.
 */
function all_prefixes(string $string): array
{
    $prefixes = [];
    $prefix = "";
    foreach (mb_str_split($string, 1, "UTF-8") as $character) {
        $prefix .= $character;
        $prefixes[] = $prefix;
    }

    return $prefixes;
}
