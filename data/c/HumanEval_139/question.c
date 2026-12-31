#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * The Brazilian factorial is defined as:
 *   brazilian_factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
 * where n > 0
 *
 * For example:
 *   special_factorial(4) returns "288"
 *
 * The function receives an integer as input and returns the special
 * factorial of this integer.
 *
 * The result can be far larger than any built-in integer type, so it is
 * returned as a null-terminated string of decimal digits, without leading
 * zeros. The string is allocated with malloc, and the caller must free it.
 */
char *special_factorial(int64_t n)
{
    (void)n;
    return NULL;
}
