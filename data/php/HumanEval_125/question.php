<?php

/**
 * Splits a string of words into a list of words.
 *
 * - If the text contains whitespace, it is split on whitespace.
 * - Otherwise, if the text contains a comma ',', it is split on commas.
 * - Otherwise, the result is the number of lower-case letters that have an odd
 *   order in the alphabet, where 'a' is 0, 'b' is 1, ... and 'z' is 25.
 *
 * Examples:
 *
 *     split_words("Hello world!"); // ["Hello", "world!"]
 *     split_words("Hello,world!"); // ["Hello", "world!"]
 *     split_words("abcdef");       // 3
 *
 * @param string $txt The text to split, in UTF-8.
 *
 * @return list<string>|int The list of words, or the number of letters.
 */
function split_words(string $txt): array|int
{
    throw new \LogicException("not implemented");
}
