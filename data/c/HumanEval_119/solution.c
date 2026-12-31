#include <stdbool.h>
#include <stddef.h>

/* Scans s and updates the count of open parentheses in *depth.
 * Returns false if the count ever becomes negative. */
static bool scan_parens(const char *s, long long *depth)
{
    for (; *s != '\0'; s++) {
        if (*s == '(') {
            ++*depth;
        } else if (--*depth < 0) {
            return false;
        }
    }
    return true;
}

/* Checks if the concatenation of first and second is balanced. */
static bool is_good_concat(const char *first, const char *second)
{
    long long depth = 0;
    return scan_parens(first, &depth) && scan_parens(second, &depth) && depth == 0;
}

/**
 * You are given an array of two strings; both strings consist of open
 * parentheses '(' or close parentheses ')' only.
 * Your job is to check if it is possible to concatenate the two strings in
 * some order, so that the resulting string will be good.
 * A string S is considered to be good if and only if all parentheses in S
 * are balanced. For example: the string "(())()" is good, while the string
 * "())" is not.
 *
 * @param lst  array of exactly two NUL-terminated strings; not modified
 * @return "Yes" if there is a way to make a good string, and "No" otherwise.
 *         The result is a string literal: the caller must not modify or
 *         free it.
 *
 * Examples:
 *   match_parens((const char *[]){"()(", ")"}) returns "Yes"
 *   match_parens((const char *[]){")", ")"}) returns "No"
 */
const char *match_parens(const char *const lst[2])
{
    if (is_good_concat(lst[0], lst[1]) || is_good_concat(lst[1], lst[0])) {
        return "Yes";
    }
    return "No";
}
