#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Everyone knows the Fibonacci sequence, it was studied deeply by
 * mathematicians in the last couple of centuries. However, what people don't
 * know is the Tribonacci sequence.
 *
 * The Tribonacci sequence is defined by the recurrence:
 *   tri(1) = 3
 *   tri(n) = 1 + n / 2, if n is even.
 *   tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.
 *
 * For example:
 *   tri(2) = 1 + (2 / 2) = 2
 *   tri(4) = 3
 *   tri(3) = tri(2) + tri(1) + tri(4)
 *          = 2 + 3 + 3 = 8
 *
 * Given a non-negative integer n, return an array of the first n + 1 numbers
 * of the Tribonacci sequence, tri(0) to tri(n), as doubles.
 *
 * The array is allocated with malloc and its length is stored in *out_len.
 * The caller must release it with free().
 *
 * Example:
 *   size_t len;
 *   double *seq = tri(3, &len);
 *   // seq is {1, 3, 2, 8} and len is 4
 *   free(seq);
 */
double *tri(int64_t n, size_t *out_len)
{
    *out_len = 0;
    if (n < 0) {
        return NULL;
    }

    size_t len = (size_t)n + 1;
    double *seq = malloc(len * sizeof *seq);
    if (seq == NULL) {
        return NULL;
    }

    for (size_t i = 0; i < len; i++) {
        if (i == 1) {
            seq[i] = 3.0;
        } else if (i % 2 == 0) {
            seq[i] = 1.0 + (double)(i / 2);
        } else {
            /* i + 1 is even, so tri(i + 1) is known directly. */
            double next = 1.0 + (double)((i + 1) / 2);
            seq[i] = seq[i - 1] + seq[i - 2] + next;
        }
    }

    *out_len = len;
    return seq;
}
