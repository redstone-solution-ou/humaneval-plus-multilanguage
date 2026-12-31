#include <stddef.h>
#include <stdint.h>

/*
 * Return how many of the n integers in arr have a sum of digits > 0.
 *
 * If a number is negative, its first signed digit is negative:
 * e.g. -123 has the signed digits -1, 2 and 3.
 *
 * Any int64_t value may appear in arr, including INT64_MIN.
 * When n is 0, arr is not read and the result is 0.
 *
 * Examples:
 *   count_nums(NULL, 0)                        == 0
 *   count_nums((int64_t[]){-1, 11, -11}, 3)    == 1
 *   count_nums((int64_t[]){1, 1, 2}, 3)        == 3
 */
size_t count_nums(const int64_t *arr, size_t n)
{
    (void)arr;
    (void)n;
    return 0;
}
