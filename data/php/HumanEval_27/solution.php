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
    // Lowercase the whole string to resolve the final sigmas from their context.
    // U+0130 is the only character whose lowercase has several code points:
    // replace it with "I" to keep the positions aligned.
    $aligned = str_replace("\u{0130}", 'I', $string);
    $lowered = mb_str_split(mb_strtolower($aligned, 'UTF-8'), 1, 'UTF-8');

    $result = '';
    foreach (mb_str_split($string, 1, 'UTF-8') as $i => $char) {
        $lower = mb_strtolower($char, 'UTF-8');
        $upper = mb_strtoupper($char, 'UTF-8');

        if ($char === "\u{03A3}") {
            $result .= $lowered[$i];
        } elseif ($char === $upper) {
            // Uppercase, or without case (then $lower is $char too).
            $result .= $lower;
        } elseif ($char === $lower) {
            $result .= $upper;
        } else {
            // Titlecase: neither lowercase nor uppercase.
            $result .= $char;
        }
    }

    return $result;
}
