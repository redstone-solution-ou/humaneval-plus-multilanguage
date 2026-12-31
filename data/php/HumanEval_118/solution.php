<?php

declare(strict_types=1);

/**
 * Tells whether a single character is an English vowel (a, e, i, o, u), in either case.
 */
function is_vowel(string $char): bool
{
    return str_contains("aeiouAEIOU", $char);
}

/**
 * You are given a word. Your task is to find the closest vowel that stands
 * between two consonants, searching from the right side of the word
 * (case sensitive).
 *
 * Vowels at the beginning and at the end of the word do not count. Return an
 * empty string if no vowel meets the above condition.
 *
 * You may assume that the given string contains English letters only.
 *
 * Examples:
 *
 *     get_closest_vowel("yogurt") // => "u"
 *     get_closest_vowel("FULL")   // => "U"
 *     get_closest_vowel("quick")  // => ""
 *     get_closest_vowel("ab")     // => ""
 *
 * @param string $word A word made of English letters.
 *
 * @return string The vowel found, with its original case, or an empty string.
 */
function get_closest_vowel(string $word): string
{
    for ($i = strlen($word) - 2; $i > 0; $i--) {
        if (is_vowel($word[$i]) && !is_vowel($word[$i - 1]) && !is_vowel($word[$i + 1])) {
            return $word[$i];
        }
    }

    return "";
}
