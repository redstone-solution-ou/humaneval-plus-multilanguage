#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Insert the number `delimiter` between every two consecutive elements of
 * the array `numbers`, which holds `numbers_len` elements.
 *
 * Returns a newly allocated array and stores its length in `*result_len`.
 * The caller owns the returned array and must release it with free().
 * When the result is empty, `*result_len` is 0 and the returned pointer may
 * be NULL. The input array is not modified.
 *
 * Examples:
 *   intersperse(NULL, 0, 4, &len)
 *     -> {}, len == 0
 *   intersperse((int64_t[]){1, 2, 3}, 3, 4, &len)
 *     -> {1, 4, 2, 4, 3}, len == 5
 */
int64_t *intersperse(const int64_t *numbers, size_t numbers_len, int64_t delimiter, size_t *result_len)
{
    (void)numbers;
    (void)numbers_len;
    (void)delimiter;
    (void)result_len;
    abort();
}
