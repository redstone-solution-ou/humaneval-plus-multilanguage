#include <stdlib.h>
#include <string.h>

/*
 * Returns the string encoded by cycling groups of three characters.
 *
 * The string is split into groups of three characters (the last group may be
 * shorter). In each full group, the first character moves to the end of the
 * group. A group of fewer than three characters is left unchanged.
 *
 * s is a NUL-terminated ASCII string. The result is a NUL-terminated string
 * allocated with malloc; the caller must free it. Returns NULL if the
 * allocation fails.
 */
char *encode_cyclic(const char *s)
{
    size_t len = strlen(s);
    char *out = malloc(len + 1);
    if (out == NULL) {
        return NULL;
    }

    size_t i = 0;
    for (; len - i >= 3; i += 3) {
        out[i] = s[i + 1];
        out[i + 1] = s[i + 2];
        out[i + 2] = s[i];
    }
    /* Copy the incomplete last group and the terminating NUL. */
    memcpy(out + i, s + i, len - i + 1);
    return out;
}

/*
 * Takes as input a string encoded with the encode_cyclic function.
 * Returns the decoded string.
 *
 * s is a NUL-terminated ASCII string and is not modified. The result is a
 * NUL-terminated string allocated with malloc; the caller must free it.
 * Returns NULL if the allocation fails.
 */
char *decode_cyclic(const char *s)
{
    size_t len = strlen(s);
    char *out = malloc(len + 1);
    if (out == NULL) {
        return NULL;
    }

    size_t i = 0;
    for (; len - i >= 3; i += 3) {
        out[i] = s[i + 2];
        out[i + 1] = s[i];
        out[i + 2] = s[i + 1];
    }
    /* Copy the incomplete last group and the terminating NUL. */
    memcpy(out + i, s + i, len - i + 1);
    return out;
}
