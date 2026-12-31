<?php

/**
 * Filters a list of strings, keeping only the ones that start with the given prefix.
 *
 * The matching strings are returned in their original order, duplicates included,
 * as a list (keys 0, 1, 2, ...). Every string starts with the empty prefix.
 *
 * Strings are encoded in UTF-8 and may contain non-ASCII text. A character is a
 * Unicode code point, not a byte. The comparison is case-sensitive and applies no
 * Unicode normalization.
 *
 * Examples:
 *
 *     filter_by_prefix([], "a");
 *     // []
 *
 *     filter_by_prefix(["abc", "bcd", "cde", "array"], "a");
 *     // ["abc", "array"]
 *
 * @param list<string> $strings the strings to filter
 * @param string $prefix the prefix to look for
 *
 * @return list<string> the strings that start with $prefix
 */
function filter_by_prefix(array $strings, string $prefix): array
{
    // UTF-8 is self-synchronizing: for valid strings, a byte prefix is
    // also a code point prefix.
    return array_values(array_filter(
        $strings,
        static fn (string $s): bool => str_starts_with($s, $prefix),
    ));
}
