#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/*
 * You are given an array arr of n integers. Compute the sum of the magnitudes
 * of the integers multiplied by the product of the signs of all the numbers in
 * the array, where each sign is represented by 1, -1 or 0.
 *
 * On success, store the value in *result and return true.
 * If the array is empty (n == 0), there is no result: return false and leave
 * *result untouched.
 *
 * Examples:
 *   int64_t r;
 *   prod_signs((const int64_t[]){1, 2, 2, -4}, 4, &r)  returns true,  r == -9
 *   prod_signs((const int64_t[]){0, 1}, 2, &r)         returns true,  r == 0
 *   prod_signs(NULL, 0, &r)                            returns false
 */
bool prod_signs(const int64_t *arr, size_t n, int64_t *result)
{
    (void)arr;
    (void)n;
    (void)result;
    return false;
}
