<?php

/**
 * Returns true if the last character of the given string is an alphabetical
 * character (a-z or A-Z) and is not a part of a word, and false otherwise.
 *
 * Note: a "word" is a group of characters separated by spaces.
 *
 * Examples:
 *
 *     check_if_last_char_is_a_letter("apple pie");   // false
 *     check_if_last_char_is_a_letter("apple pi e");  // true
 *     check_if_last_char_is_a_letter("apple pi e "); // false
 *     check_if_last_char_is_a_letter("");            // false
 */
function check_if_last_char_is_a_letter(string $text): bool
{
    return preg_match('/(?:\A| )[A-Za-z]\z/', $text) === 1;
}
