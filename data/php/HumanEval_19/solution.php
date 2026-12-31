<?php

/**
 * Sorts a space-delimited string of number words from smallest to largest.
 *
 * The valid words are 'zero', 'one', 'two', 'three', 'four', 'five', 'six',
 * 'seven', 'eight' and 'nine'.
 *
 * Example:
 *
 *     sort_numbers('three one five'); // 'one three five'
 *
 * @param string $numbers The number words, separated by single spaces.
 *
 * @return string The same words, sorted by numeric value and separated by single spaces.
 */
function sort_numbers(string $numbers): string
{
    $values = [
        'zero' => 0,
        'one' => 1,
        'two' => 2,
        'three' => 3,
        'four' => 4,
        'five' => 5,
        'six' => 6,
        'seven' => 7,
        'eight' => 8,
        'nine' => 9,
    ];

    $words = array_filter(
        explode(' ', $numbers),
        static fn(string $word): bool => $word !== '',
    );
    usort(
        $words,
        static fn(string $a, string $b): int => $values[$a] <=> $values[$b],
    );

    return implode(' ', $words);
}
