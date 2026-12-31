<?php

declare(strict_types=1);

/**
 * Concatenates a list of strings into a single string.
 *
 * The strings are encoded in UTF-8 and may hold non-ASCII text. A character
 * is a Unicode code point, not a byte or a UTF-16 unit.
 *
 * Examples:
 *
 *     concatenate([]);              // ""
 *     concatenate(["a", "b", "c"]); // "abc"
 *
 * @param list<string> $strings The strings to concatenate, in order.
 *
 * @return string The concatenation of all the strings.
 */
function concatenate(array $strings): string
{
    throw new \LogicException("not implemented");
}
