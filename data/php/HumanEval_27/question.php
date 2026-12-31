<?php

declare(strict_types=1);

/**
 * For a given string, flip lowercase characters to uppercase and uppercase to lowercase.
 *
 * The string is valid UTF-8, and may hold non-ASCII text. A character is a
 * Unicode code point, not a byte. The flip uses the full Unicode case mappings:
 * - one character can become several ones ("ß" becomes "SS");
 * - an uppercase sigma "Σ" at the end of a word becomes "ς", and "σ" elsewhere;
 * - characters that are neither lowercase nor uppercase, including the
 *   titlecase ones such as "ǅ", stay unchanged.
 *
 * Examples:
 *
 *     flip_case('Hello'); // 'hELLO'
 *
 * @param string $string the UTF-8 string to flip
 *
 * @return string the UTF-8 string with the case of each character flipped
 */
function flip_case(string $string): string
{
    throw new \LogicException("not implemented");
}
