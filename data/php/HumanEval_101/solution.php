<?php

declare(strict_types=1);

/**
 * Splits a string of words separated by commas or whitespace into a list of
 * its words.
 *
 * Any run of consecutive commas and whitespace characters (including Unicode
 * whitespace) counts as a single separator, so the result never contains empty
 * strings. A string without any words gives an empty array.
 *
 * Examples:
 *
 *     words_string("Hi, my name is John") === ["Hi", "my", "name", "is", "John"]
 *     words_string("One, two, three, four, five, six") === ["One", "two", "three", "four", "five", "six"]
 *
 * @param string $s The words, as a UTF-8 string.
 *
 * @return list<string> The words, in their original order.
 */
function words_string(string $s): array
{
    return preg_split('/[,\x{09}-\x{0D}\x{1C}-\x{1F}\x{85}\p{Z}]+/u', $s, -1, PREG_SPLIT_NO_EMPTY);
}
