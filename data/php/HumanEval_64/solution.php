<?php

/**
 * Returns the number of vowels in a word.
 *
 * The vowels are 'a', 'e', 'i', 'o' and 'u', in lower case or in upper case.
 * The letter 'y' is also a vowel, but only when it is at the end of the word.
 *
 * Examples:
 *
 *     vowels_count("abcde"); // 2
 *     vowels_count("ACEDY"); // 3
 *
 * @param string $s the word
 *
 * @return int the number of vowels in the word
 */
function vowels_count(string $s): int
{
    $count = 0;
    foreach (count_chars($s, 1) as $byte => $occurrences) {
        if (str_contains("aeiouAEIOU", chr($byte))) {
            $count += $occurrences;
        }
    }

    if (str_ends_with($s, "y") || str_ends_with($s, "Y")) {
        $count++;
    }

    return $count;
}
