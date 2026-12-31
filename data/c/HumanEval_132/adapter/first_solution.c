#include <stdbool.h>

/*
 * Takes a null-terminated string that contains only square brackets.
 * Returns true if and only if there is a valid subsequence of brackets
 * where at least one bracket in the subsequence is nested.
 *
 * is_nested("[[]]")           => true
 * is_nested("[]]]]]]][[[[[]") => false
 * is_nested("[][]")           => false
 * is_nested("[]")             => false
 * is_nested("[[][]]")         => true
 * is_nested("[[]][[")         => true
 */
bool is_nested(const char *string);

bool is_nested(const char *string)
{
    /* Look for the subsequence "[[]]". */
    static const char pattern[] = "[[]]";
    int matched = 0;

    for (const char *p = string; *p != '\0'; p++) {
        if (*p == pattern[matched]) {
            matched++;
            if (matched == 4) {
                return true;
            }
        }
    }
    return false;
}
