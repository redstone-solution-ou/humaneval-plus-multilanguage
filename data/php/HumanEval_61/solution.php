<?php

declare(strict_types=1);

/**
 * Checks whether a string of brackets is balanced.
 *
 * $brackets is a string of "(" and ")".
 * Returns true if every opening bracket has a corresponding closing bracket.
 *
 * Examples:
 *
 *     correct_bracketing("(");      // false
 *     correct_bracketing("()");     // true
 *     correct_bracketing("(()())"); // true
 *     correct_bracketing(")(()");   // false
 *
 * @param string $brackets A string made of "(" and ")".
 *
 * @return bool True if the brackets are correctly matched, false otherwise.
 */
function correct_bracketing(string $brackets): bool
{
    $depth = 0;
    $length = strlen($brackets);

    for ($i = 0; $i < $length; $i++) {
        if ($brackets[$i] === "(") {
            $depth++;
        } elseif ($brackets[$i] === ")") {
            $depth--;
            if ($depth < 0) {
                return false;
            }
        }
    }

    return $depth === 0;
}
