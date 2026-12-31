#include <stdbool.h>
#include <stdlib.h>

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
    /*
     * A subsequence need not be contiguous: the string holds the nested
     * subsequence "[[]]" when two ']' come after its second '['.
     */
    int opening = 0, closing = 0;
    for (const char *p = string; *p != '\0'; p++) {
        if (*p == '[') {
            if (opening < 2) {
                opening++;
            }
        } else if (*p == ']' && opening == 2) {
            if (++closing == 2) {
                return true;
            }
        }
    }
    return false;
}
