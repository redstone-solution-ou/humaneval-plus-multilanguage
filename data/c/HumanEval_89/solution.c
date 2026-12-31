#include <stdlib.h>
#include <string.h>

/*
 * Encrypts a string by rotating the alphabet.
 *
 * Each lowercase letter 'a'..'z' is shifted down the alphabet by two
 * multiplied by two places (4 places), wrapping around from 'z' to 'a'.
 * All other bytes are copied unchanged.
 *
 * s is a NUL-terminated string and is not modified.
 *
 * Returns a newly allocated NUL-terminated string. The caller must release
 * it with free().
 *
 * For example:
 *   encrypt("hi") returns "lm"
 *   encrypt("asdfghjkl") returns "ewhjklnop"
 *   encrypt("gf") returns "kj"
 *   encrypt("et") returns "ix"
 */
char *encrypt(const char *s)
{
    size_t len = strlen(s);
    char *out = malloc(len + 1);
    if (out == NULL) {
        return NULL;
    }
    for (size_t i = 0; i < len; i++) {
        char ch = s[i];
        if (ch >= 'a' && ch <= 'z') {
            ch = (char)('a' + (ch - 'a' + 2 * 2) % 26);
        }
        out[i] = ch;
    }
    out[len] = '\0';
    return out;
}
