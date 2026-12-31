#include <stdint.h>
#include <stdlib.h>

/*
 * Convert the non-negative number x to the given numerical base.
 *
 * Returns the representation of x in that base as a null-terminated string
 * of digits, most significant digit first, without leading zeros (the
 * representation of 0 is "0"). The base is at least 2 and less than 10.
 *
 * The string is allocated with malloc; the caller must free it.
 *
 * Examples:
 *   change_base(8, 3) returns "22"
 *   change_base(8, 2) returns "1000"
 *   change_base(7, 2) returns "111"
 */
char *change_base(int64_t x, int64_t base)
{
    (void)x;
    (void)base;
    return NULL;
}
