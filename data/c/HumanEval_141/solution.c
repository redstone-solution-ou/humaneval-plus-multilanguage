#include <stddef.h>
#include <string.h>

/* A letter of the Latin alphabet is 'a'-'z' or 'A'-'Z' only. */
static int is_latin_letter(char ch)
{
    return (ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z');
}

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
    if (!is_latin_letter(file_name[0])) {
        return "No";
    }

    /* Bytes of multi-byte UTF-8 sequences never equal an ASCII character. */
    int digits = 0;
    for (const char *p = file_name; *p != '\0'; p++) {
        if (*p >= '0' && *p <= '9' && ++digits > 3) {
            return "No";
        }
    }

    const char *dot = strchr(file_name, '.');
    if (dot == NULL) {
        return "No";
    }

    /* An exact match of the suffix also excludes a second dot. */
    const char *suffix = dot + 1;
    if (strcmp(suffix, "txt") == 0 || strcmp(suffix, "exe") == 0 ||
        strcmp(suffix, "dll") == 0) {
        return "Yes";
    }
    return "No";
}
