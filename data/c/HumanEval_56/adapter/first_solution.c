#include <stdbool.h>
#include <stddef.h>

/*
 * brackets is a null-terminated string of '<' and '>'.
 * Return true if every opening bracket has a corresponding closing bracket,
 * and false otherwise.
 *
 * Examples:
 *   correct_bracketing("<")      => false
 *   correct_bracketing("<>")     => true
 *   correct_bracketing("<<><>>") => true
 *   correct_bracketing("><<>")   => false
 */
bool correct_bracketing(const char *brackets)
{
    size_t depth = 0;

    for (const char *p = brackets; *p != '\0'; p++) {
        if (*p == '<') {
            depth++;
        } else if (*p == '>') {
            if (depth == 0) {
                return false;
            }
            depth--;
        }
    }
    return depth == 0;
}
