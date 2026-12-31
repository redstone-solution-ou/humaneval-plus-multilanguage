#include <stdlib.h>

/**
 * Compute the MD5 hash of a string.
 *
 * Given a NUL-terminated string `text`, return the MD5 digest of its bytes
 * (without the terminating NUL) as a NUL-terminated string of 32 lowercase
 * hexadecimal digits. If `text` is an empty string, return NULL.
 *
 * The returned string is allocated with malloc; the caller must free it.
 *
 * Example:
 *   string_to_md5("Hello world") returns "3e25960a79dbc69b674cd4ec67a72c62"
 */
char *string_to_md5(const char *text)
{
    (void)text;
    abort();
}
