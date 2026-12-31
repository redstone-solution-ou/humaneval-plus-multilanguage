<?php

declare(strict_types=1);

/**
 * Tells whether the length of a string, in characters, is a prime number.
 *
 * The string is encoded in UTF-8, and its length is its number of characters
 * (code points), not its number of bytes.
 *
 * Examples:
 *
 *     prime_length("Hello");   // true
 *     prime_length("abcdcba"); // true
 *     prime_length("kittens"); // true
 *     prime_length("orange");  // false
 *
 * @param string $string The string to measure.
 *
 * @return bool true if the length is a prime number, false otherwise.
 */
function prime_length(string $string): bool
{
    throw new \LogicException("not implemented");
}
