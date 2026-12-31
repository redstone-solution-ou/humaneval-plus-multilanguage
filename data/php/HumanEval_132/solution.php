<?php

declare(strict_types=1);

/**
 * Takes a string that contains only square brackets.
 * Returns true if and only if there is a valid subsequence of brackets
 * in which at least one bracket is nested.
 *
 * Examples:
 *
 *     is_nested('[[]]');           // true
 *     is_nested('[]]]]]]][[[[[]'); // false
 *     is_nested('[][]');           // false
 *     is_nested('[]');             // false
 *     is_nested('[[][]]');         // true
 *     is_nested('[[]][[');         // true
 *
 * @param string $string a string made of the characters '[' and ']'
 * @return bool whether a valid subsequence with a nested bracket exists
 */
function is_nested(string $string): bool
{
    // A subsequence keeps the order of the brackets, but they need not be
    // consecutive: a nested one exists exactly when '[[]]' is a subsequence,
    // that is, when two closing brackets follow the second opening bracket.
    $first = strpos($string, '[');
    if ($first === false) {
        return false;
    }
    $second = strpos($string, '[', $first + 1);
    if ($second === false) {
        return false;
    }

    return substr_count($string, ']', $second + 1) >= 2;
}
