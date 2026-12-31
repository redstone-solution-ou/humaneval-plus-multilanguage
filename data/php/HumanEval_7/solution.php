<?php

declare(strict_types=1);

/**
 * Filters a list of strings, keeping only the ones that contain the given substring.
 *
 * The result is a list (with consecutive keys from 0), in the original order.
 *
 * Examples:
 *
 *     filter_by_substring([], 'a');
 *     // []
 *
 *     filter_by_substring(['abc', 'bacd', 'cde', 'array'], 'a');
 *     // ['abc', 'bacd', 'array']
 *
 * @param list<string> $strings
 * @param string $substring
 * @return list<string>
 */
function filter_by_substring(array $strings, string $substring): array
{
    return array_values(array_filter(
        $strings,
        static fn (string $s): bool => str_contains($s, $substring),
    ));
}
