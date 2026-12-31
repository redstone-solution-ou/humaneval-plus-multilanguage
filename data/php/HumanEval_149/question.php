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
    throw new \LogicException("not implemented");
}
