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
    // A nested valid subsequence exists exactly when "[[]]" is a subsequence.
    $pattern = '[[]]';
    $matched = 0;
    $length = strlen($string);
    for ($i = 0; $i < $length; $i++) {
        if ($string[$i] === $pattern[$matched]) {
            $matched++;
            if ($matched === 4) {
                return true;
            }
        }
    }

    return false;
}
