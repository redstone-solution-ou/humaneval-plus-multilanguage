<?php

/**
 * Given a string of space-separated lowercase letters, returns an array that maps
 * each letter with the most repetitions to its number of occurrences.
 * If several letters have the same highest count, all of them are returned.
 *
 * The string is encoded in UTF-8 and may contain non-ASCII letters: a letter is
 * a Unicode code point, not a byte. The order of the entries in the result does
 * not matter.
 *
 * Examples:
 *   histogram("a b c")     returns ["a" => 1, "b" => 1, "c" => 1]
 *   histogram("a b b a")   returns ["a" => 2, "b" => 2]
 *   histogram("a b c a b") returns ["a" => 2, "b" => 2]
 *   histogram("b b b b a") returns ["b" => 4]
 *   histogram("")          returns []
 *
 * @param string $letters the letters, separated by spaces
 * @return array<string, int> the most frequent letters, with their count
 */
function histogram(string $letters): array
{
    $tokens = array_filter(
        explode(' ', $letters),
        fn(string $token): bool => $token !== ''
    );
    if ($tokens === []) {
        return [];
    }

    $counts = array_count_values($tokens);
    $max = max($counts);

    return array_filter($counts, fn(int $count): bool => $count === $max);
}
