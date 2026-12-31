<?php

declare(strict_types=1);

/**
 * Returns an ordered version of a string.
 *
 * In the ordered version, every word (words are separated by spaces) is
 * replaced by a new word whose characters are arranged in ascending order of
 * their character code (ASCII value, or Unicode code point for the other
 * characters).
 *
 * Note: the order of the words and the blank spaces of the sentence must be
 * kept.
 *
 * Examples:
 *
 *     anti_shuffle('Hi');             // returns 'Hi'
 *     anti_shuffle('hello');          // returns 'ehllo'
 *     anti_shuffle('Hello World!!!'); // returns 'Hello !!!Wdlor'
 *
 * @param string $s The sentence, in UTF-8.
 *
 * @return string The sentence with the characters of each word sorted.
 */
function anti_shuffle(string $s): string
{
    $sortWord = static function (string $word): string {
        $chars = mb_str_split($word, 1, 'UTF-8');
        // The byte order of UTF-8 is the order of the code points.
        sort($chars, SORT_STRING);

        return implode('', $chars);
    };

    return implode(' ', array_map($sortWord, explode(' ', $s)));
}
