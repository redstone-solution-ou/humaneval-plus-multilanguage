#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/* Reads one code point of the valid UTF-8 string *p and advances *p past it. */
static int32_t next_code_point(const char **p)
{
    const unsigned char *u = (const unsigned char *)*p;
    int32_t cp;
    int len;

    if (u[0] < 0x80) {
        cp = u[0];
        len = 1;
    } else if (u[0] < 0xE0) {
        cp = u[0] & 0x1F;
        len = 2;
    } else if (u[0] < 0xF0) {
        cp = u[0] & 0x0F;
        len = 3;
    } else {
        cp = u[0] & 0x07;
        len = 4;
    }
    for (int i = 1; i < len; i++)
        cp = (cp << 6) | (u[i] & 0x3F);
    *p += len;
    return cp;
}

/*
 * Returns the encoded string, made by shifting every character by 5 in the
 * alphabet.
 *
 * s is a NUL-terminated UTF-8 string. A character is a Unicode code point,
 * not a byte. Each code point cp gives exactly one letter:
 * 'a' + ((cp + 5 - 'a') mod 26), where mod is never negative.
 *
 * The result is a NUL-terminated string allocated with malloc; the caller
 * frees it. Returns NULL if the allocation fails.
 */
char *encode_shift(const char *s)
{
    char *out = malloc(strlen(s) + 1);
    size_t n = 0;

    if (out == NULL)
        return NULL;
    while (*s != '\0') {
        int32_t r = (next_code_point(&s) + 5 - 'a') % 26;
        if (r < 0)
            r += 26;
        out[n++] = (char)('a' + r);
    }
    out[n] = '\0';
    return out;
}

/*
 * Takes as input a string encoded with the encode_shift function. Returns the
 * decoded string.
 *
 * s is a NUL-terminated UTF-8 string, and it may hold non-ASCII text. A
 * character is a Unicode code point, not a byte. Every code point cp of s,
 * including one that is not a lowercase letter, gives exactly one letter of
 * the result: 'a' + ((cp - 5 - 'a') mod 26), where mod is never negative.
 *
 * The result is a NUL-terminated string allocated with malloc; the caller
 * frees it. The input is not modified.
 */
char *decode_shift(const char *s)
{
    /* Each code point takes at least one byte and gives one ASCII letter. */
    char *out = malloc(strlen(s) + 1);
    size_t n = 0;

    if (out == NULL)
        return NULL;
    while (*s != '\0') {
        int32_t r = (next_code_point(&s) - 5 - 'a') % 26;
        if (r < 0)
            r += 26;
        out[n++] = (char)('a' + r);
    }
    out[n] = '\0';
    return out;
}
