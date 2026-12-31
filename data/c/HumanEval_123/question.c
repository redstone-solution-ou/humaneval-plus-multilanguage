#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Given a positive integer n, return a sorted array that has the odd numbers
 * in the Collatz sequence of n.
 *
 * The Collatz conjecture is a conjecture in mathematics that concerns a
 * sequence defined as follows: start with any positive integer n. Then each
 * term is obtained from the previous term as follows: if the previous term is
 * even, the next term is one half of the previous term. If the previous term
 * is odd, the next term is 3 times the previous term plus 1. The conjecture is
 * that no matter what value of n, the sequence will always reach 1.
 *
 * The result is allocated with malloc, and its length is stored in *out_len.
 * The caller must free it.
 *
 * Notes:
 *   1. The Collatz sequence of 1 is {1}.
 *   2. The returned array is sorted in increasing order.
 *   3. Every odd term of the sequence fits in an int64_t, but an even term
 *      (3 times an odd term plus 1) may not.
 *
 * For example:
 *   size_t len;
 *   int64_t *odds = get_odd_collatz(5, &len);
 *   // odds is {1, 5} and len is 2: the Collatz sequence for 5 is
 *   // {5, 16, 8, 4, 2, 1}, so the odd numbers are only 1 and 5.
 *   free(odds);
 */
int64_t *get_odd_collatz(int64_t n, size_t *out_len)
{
    (void)n;
    *out_len = 0;
    return NULL;
}
