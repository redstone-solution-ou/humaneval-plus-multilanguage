#include <stdint.h>
#include <string.h>

/*
 * Find how many times a given substring can be found in the original string.
 * Count overlapping cases.
 *
 * Both arguments are NUL-terminated strings and are not modified.
 *
 * Examples:
 *   how_many_times("", "a")      returns 0
 *   how_many_times("aaa", "a")   returns 3
 *   how_many_times("aaaa", "aa") returns 3
 */
int64_t how_many_times(const char *string, const char *substring)
{
    size_t n = strlen(string);
    size_t m = strlen(substring);
    int64_t count = 0;

    for (size_t i = 0; i + m <= n; i++) {
        if (memcmp(string + i, substring, m) == 0) {
            count++;
        }
    }
    return count;
}
