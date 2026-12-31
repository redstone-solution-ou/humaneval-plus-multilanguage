#include <stdint.h>

/*
 * Return the sum of the ASCII codes of the uppercase characters
 * ('A' to 'Z') in the NUL-terminated string s. All other characters
 * are ignored.
 *
 * Examples:
 *   digit_sum("")        => 0
 *   digit_sum("abAB")    => 131
 *   digit_sum("abcCd")   => 67
 *   digit_sum("helloE")  => 69
 *   digit_sum("woArBld") => 131
 *   digit_sum("aAaaaXa") => 153
 */
int64_t digit_sum(const char *s)
{
    int64_t sum = 0;

    for (; *s != '\0'; s++) {
        if (*s >= 'A' && *s <= 'Z') {
            sum += *s;
        }
    }
    return sum;
}
