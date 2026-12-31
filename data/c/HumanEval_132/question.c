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
    (void)string;
    /* TODO: implement */
    abort();
}
