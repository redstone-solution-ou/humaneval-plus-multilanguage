#include <stdint.h>
#include <stdlib.h>

/*
 * A basket of fruit contains apples, oranges and mangoes.
 *
 * s is a NUL-terminated string that gives the number of apples and the number
 * of oranges in the basket, and n is the total number of fruits in the basket.
 * Return the number of mangoes in the basket.
 *
 * The string s is not modified.
 *
 * Examples:
 *   fruit_distribution("5 apples and 6 oranges", 19)    returns 19 - 5 - 6 = 8
 *   fruit_distribution("0 apples and 1 oranges", 3)     returns 3 - 0 - 1 = 2
 *   fruit_distribution("2 apples and 3 oranges", 100)   returns 100 - 2 - 3 = 95
 *   fruit_distribution("100 apples and 1 oranges", 120) returns 120 - 100 - 1 = 19
 */
int64_t fruit_distribution(const char *s, int64_t n)
{
    while (*s != '\0') {
        if (*s >= '0' && *s <= '9') {
            char *end;
            n -= strtoll(s, &end, 10);
            s = end;
        } else {
            s++;
        }
    }
    return n;
}
