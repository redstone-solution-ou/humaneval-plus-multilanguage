<?php

declare(strict_types=1);

/**
 * Returns the word with the maximum number of unique characters.
 *
 * The list contains different words. If several words have the maximum number
 * of unique characters, returns the one that comes first in lexicographical
 * order.
 *
 * Examples:
 *
 *     find_max(["name", "of", "string"]) === "string"
 *     find_max(["name", "enam", "game"]) === "enam"
 *     find_max(["aaaaaaa", "bb", "cc"]) === "aaaaaaa"
 *
 * @param list<string> $words
 */
function find_max(array $words): string
{
    $best = "";
    $bestCount = 0;

    foreach ($words as $word) {
        $count = count(array_unique(mb_str_split($word, 1, "UTF-8"), SORT_STRING));
        if ($count > $bestCount || ($count === $bestCount && strcmp($word, $best) < 0)) {
            $best = $word;
            $bestCount = $count;
        }
    }

    return $best;
}
