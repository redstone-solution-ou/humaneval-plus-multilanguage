#include <stdbool.h>
#include <stddef.h>
#include <string.h>

/*
 * Return true if the last character of the null-terminated string txt is an
 * alphabetical character (an ASCII letter, 'a'-'z' or 'A'-'Z') and is not
 * part of a word, and false otherwise.
 *
 * Note: a "word" is a group of characters separated by space (' ').
 * A single letter that stands alone is not part of a word.
 *
 * Examples:
 *   check_if_last_char_is_a_letter("apple pie")   => false
 *   check_if_last_char_is_a_letter("apple pi e")  => true
 *   check_if_last_char_is_a_letter("apple pi e ") => false
 *   check_if_last_char_is_a_letter("")            => false
 */
bool check_if_last_char_is_a_letter(const char *txt)
{
    size_t len = strlen(txt);
    if (len == 0) {
        return false;
    }

    char last = txt[len - 1];
    bool is_letter = (last >= 'a' && last <= 'z') || (last >= 'A' && last <= 'Z');

    return is_letter && (len == 1 || txt[len - 2] == ' ');
}
