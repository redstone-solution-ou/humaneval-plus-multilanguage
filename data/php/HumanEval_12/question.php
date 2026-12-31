<?php

declare(strict_types=1);

/**
 * Returns the longest string of a list of strings.
 *
 * If several strings share the greatest length, returns the first of them.
 * Returns null if the list is empty.
 *
 * The strings are encoded in UTF-8. The length of a string is its number of
 * characters, where a character is a Unicode code point (not a byte and not a
 * UTF-16 unit).
 *
 * Examples:
 *
 *     longest([]);                  // null
 *     longest(["a", "b", "c"]);     // "a"
 *     longest(["a", "bb", "ccc"]);  // "ccc"
 *
 * @param list<string> $strings
 * @return string|null
 */
function longest(array $strings): ?string
{
    throw new \LogicException("not implemented");
}
