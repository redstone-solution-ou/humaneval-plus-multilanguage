<?php

declare(strict_types=1);

/**
 * Removes the strings of odd length from a list of strings, and returns
 * the remaining strings in sorted order.
 *
 * The strings are sorted by ascending length. Strings of the same length are
 * sorted alphabetically (case-sensitive, by code point). The length of a
 * string is its number of characters.
 *
 * The input is always a list of strings, never a list of numbers, and it may
 * contain duplicates, which are kept. The result is a list with consecutive
 * keys that start at 0.
 *
 * Examples:
 *     sorted_list_sum(["aa", "a", "aaa"]);       // ["aa"]
 *     sorted_list_sum(["ab", "a", "aaa", "cd"]); // ["ab", "cd"]
 *
 * @param list<string> $lst
 * @return list<string>
 */
function sorted_list_sum(array $lst): array
{
    $words = array_filter(
        $lst,
        static fn(string $word): bool => mb_strlen($word, 'UTF-8') % 2 === 0
    );

    // strcmp compares bytes, which for UTF-8 is the order of the code points.
    usort(
        $words,
        static fn(string $a, string $b): int =>
            (mb_strlen($a, 'UTF-8') <=> mb_strlen($b, 'UTF-8')) ?: strcmp($a, $b)
    );

    return $words;
}
