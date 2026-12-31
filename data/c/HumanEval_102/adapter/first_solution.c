#include <stdint.h>

/*
 * Returns the biggest even integer in the range [x, y], both ends included.
 * x and y are positive. If there is no such number, returns -1.
 *
 * Examples:
 *   choose_num(12, 15) returns 14
 *   choose_num(13, 12) returns -1
 */
int64_t choose_num(int64_t x, int64_t y);

int64_t choose_num(int64_t x, int64_t y)
{
    if (x > y) {
        return -1;
    }
    if (y % 2 == 0) {
        return y;
    }
    /* y is odd: y - 1 is the only candidate left to check against x. */
    return y - 1 >= x ? y - 1 : -1;
}
