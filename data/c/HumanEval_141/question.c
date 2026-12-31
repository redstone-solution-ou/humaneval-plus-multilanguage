#include <stddef.h>
#include <string.h>

/*
 * Checks whether a string is a valid file name.
 *
 * Returns "Yes" if the file's name is valid, and "No" otherwise.
 * A file's name is valid if and only if all the following conditions are met:
 * - There are not more than three digits ('0'-'9') in the file's name.
 * - The file's name contains exactly one dot '.'.
 * - The substring before the dot is not empty, and it starts with a letter
 *   from the Latin alphabet ('a'-'z' and 'A'-'Z').
 * - The substring after the dot is one of these: "txt", "exe", "dll".
 *
 * file_name is a NUL-terminated UTF-8 string that may contain non-ASCII text.
 * A character is a Unicode code point, not a byte.
 *
 * The result is a string literal with static storage duration: the caller must
 * not modify it or free it.
 *
 * Examples:
 *   file_name_check("example.txt")  => "Yes"
 *   file_name_check("1example.dll") => "No" (the name should start with a
 *                                      letter of the Latin alphabet)
 */
const char *file_name_check(const char *file_name)
{
    (void)file_name;
    return NULL;
}
