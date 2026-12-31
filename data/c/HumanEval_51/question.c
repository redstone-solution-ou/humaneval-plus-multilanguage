#include <stddef.h>
#include <stdlib.h>
#include <string.h>

/*
 * Return a copy of the string `text` without its vowels
 * (a, e, i, o, u, in lower case and in upper case).
 *
 * `text` is a NUL-terminated string and is not modified. The result is a
 * NUL-terminated string allocated with malloc; the caller must free it.
 *
 * Examples:
 *   remove_vowels("")                 returns ""
 *   remove_vowels("abcdef\nghijklm")  returns "bcdf\nghjklm"
 *   remove_vowels("abcdef")           returns "bcdf"
 *   remove_vowels("aaaaa")            returns ""
 *   remove_vowels("aaBAA")            returns "B"
 *   remove_vowels("zbcd")             returns "zbcd"
 */
char *remove_vowels(const char *text)
{
    (void)text;
    return NULL;
}
