<?php

declare(strict_types=1);

/**
 * Check if two words have the same characters.
 *
 * Examples:
 *
 *     same_chars('eabcdzzzz', 'dddzzzzzzzddeddabc'); // true
 *     same_chars('abcd', 'dddddddabc');              // true
 *     same_chars('dddddddabc', 'abcd');              // true
 *     same_chars('eabcd', 'dddddddabc');             // false
 *     same_chars('abcd', 'dddddddabce');             // false
 *     same_chars('eabcdzzzz', 'dddzzzzzzzddddabc');  // false
 *
 * @param string $s0 the first word, in UTF-8
 * @param string $s1 the second word, in UTF-8
 */
function same_chars(string $s0, string $s1): bool
{
    // Use the characters as array keys, so that each one is kept once.
    $set0 = array_fill_keys(mb_str_split($s0, 1, 'UTF-8'), true);
    $set1 = array_fill_keys(mb_str_split($s1, 1, 'UTF-8'), true);

    // == compares the key/value pairs and ignores their order.
    return $set0 == $set1;
}
