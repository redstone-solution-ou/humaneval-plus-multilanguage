#include <stdbool.h>
#include <stddef.h>
#include <string.h>

/* True if c is a continuation byte of a UTF-8 sequence. */
static bool is_continuation(char c)
{
    return ((unsigned char)c & 0xC0) == 0x80;
}

/*
 * Return true if the word b, or any of its rotations, is a substring of the
 * word a, and false otherwise.
 *
 * Both words are NUL-terminated UTF-8 strings, and a rotation moves whole
 * characters. The empty word is a substring of every word.
 *
 * Examples:
 *   cycpattern_check("abcd", "abd")     => false
 *   cycpattern_check("hello", "ell")    => true
 *   cycpattern_check("whassup", "psus") => false
 *   cycpattern_check("abab", "baa")     => true
 *   cycpattern_check("efef", "eeff")    => false
 *   cycpattern_check("himenss", "simen") => true
 */
bool cycpattern_check(const char *a, const char *b)
{
    size_t la = strlen(a);
    size_t lb = strlen(b);

    if (lb == 0) {
        return true;
    }

    for (size_t shift = 0; shift < lb; shift++) {
        if (is_continuation(b[shift])) {
            continue; /* not a character boundary */
        }
        size_t head = lb - shift;
        /* The rotation is b[shift..lb) followed by b[0..shift). */
        for (size_t i = 0; i + lb <= la; i++) {
            if (memcmp(a + i, b + shift, head) == 0 &&
                memcmp(a + i + head, b, shift) == 0) {
                return true;
            }
        }
    }
    return false;
}
