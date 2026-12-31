#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/**
 * Build an array of n values, where the value for each i from 1 to n is:
 *   - the factorial of i (1 * 2 * ... * i) if i is even,
 *   - the sum of the numbers from 1 to i otherwise.
 * i starts from 1, so the value for i is stored at index i - 1.
 *
 * @param n        number of values, 0 <= n <= 21 (so that every value fits
 *                 in an int64_t)
 * @param out_len  receives the number of elements of the returned array
 * @return         an array allocated with malloc; the caller must free() it.
 *                 When n is 0, *out_len is set to 0 and the returned pointer
 *                 may be NULL.
 *
 * Example:
 *   size_t len;
 *   int64_t *r = f(5, &len);
 *   // len == 5, r holds {1, 2, 6, 24, 15}
 *   free(r);
 */
int64_t *f(int64_t n, size_t *out_len)
{
    *out_len = 0;
    if (n <= 0) {
        return NULL;
    }

    int64_t *result = malloc((size_t)n * sizeof *result);
    if (result == NULL) {
        return NULL;
    }

    /* Updated at even i only, so 21! (which overflows) is never computed. */
    int64_t factorial = 1;
    for (int64_t i = 1; i <= n; i++) {
        if (i % 2 == 0) {
            factorial *= (i - 1) * i;
            result[i - 1] = factorial;
        } else {
            result[i - 1] = i * (i + 1) / 2;
        }
    }

    *out_len = (size_t)n;
    return result;
}
