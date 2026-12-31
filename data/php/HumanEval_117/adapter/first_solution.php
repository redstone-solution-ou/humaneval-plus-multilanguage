<?php

/**
 * Given a string $s and a natural number $n, returns a list of all the words
 * of $s that contain exactly $n consonants, in the order in which these words
 * appear in $s.
 *
 * If the string $s is empty, the function returns an empty array.
 *
 * Note: you may assume that the input string contains only letters and spaces.
 *
 * Examples:
 *
 *     select_words("Mary had a little lamb", 4) // => ["little"]
 *     select_words("Mary had a little lamb", 3) // => ["Mary", "lamb"]
 *     select_words("simple white space", 2)     // => []
 *     select_words("Hello world", 4)            // => ["world"]
 *     select_words("Uncle sam", 3)              // => ["Uncle"]
 *
 * @param string $s the words, separated by spaces
 * @param int $n the exact number of consonants
 * @return list<string> the matching words
 */
function select_words(string $s, int $n): array
{
    $result = [];
    foreach (preg_split('/\s+/u', $s, -1, PREG_SPLIT_NO_EMPTY) as $word) {
        if (preg_match_all('/[^aeiou]/iu', $word) === $n) {
            $result[] = $word;
        }
    }
    return $result;
}
