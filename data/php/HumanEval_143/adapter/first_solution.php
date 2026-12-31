<?php

function is_prime_length(int $n): bool
{
    if ($n < 2) {
        return false;
    }
    for ($d = 2; $d * $d <= $n; $d++) {
        if ($n % $d === 0) {
            return false;
        }
    }
    return true;
}

/**
 * You are given a string representing a sentence. The sentence contains some
 * words separated by a space. Return a string that contains the words from the
 * original sentence whose lengths are prime numbers. The order of the words in
 * the new string must be the same as in the original one.
 *
 * Example 1:
 *     words_in_sentence("This is a test") returns "is"
 *
 * Example 2:
 *     words_in_sentence("lets go for swimming") returns "go for"
 *
 * Constraints:
 *     - 1 <= length of $sentence <= 100
 *     - $sentence contains only letters and the spaces between the words
 *
 * @param string $sentence the words, separated by a space
 * @return string the words of prime length, joined by a space
 */
function words_in_sentence(string $sentence): string
{
    $words = preg_split('/\s+/u', $sentence, -1, PREG_SPLIT_NO_EMPTY);
    $kept = array_filter(
        $words,
        fn(string $word): bool => is_prime_length(mb_strlen($word, 'UTF-8'))
    );
    return implode(' ', $kept);
}
