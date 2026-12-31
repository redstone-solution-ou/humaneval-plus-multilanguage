#include <stdint.h>

/*
 * Given a string s, count the number of uppercase vowels
 * ('A', 'E', 'I', 'O', 'U') at even indices.
 *
 * s is a NUL-terminated UTF-8 string. Indices start at 0 and count
 * characters (code points), which are the same as bytes for ASCII text.
 *
 * For example:
 *   count_upper("aBCdEf") returns 1
 *   count_upper("abcdefg") returns 0
 *   count_upper("dBBE") returns 0
 */
int64_t count_upper(const char *s)
{
    int64_t count = 0;
    int64_t index = 0;

    for (; *s != '\0'; s++) {
        /* Skip UTF-8 continuation bytes: they do not start a character. */
        if (((unsigned char)*s & 0xC0) == 0x80) {
            continue;
        }
        if (index % 2 == 0) {
            switch (*s) {
            case 'A':
            case 'E':
            case 'I':
            case 'O':
            case 'U':
                count++;
                break;
            default:
                break;
            }
        }
        index++;
    }
    return count;
}
