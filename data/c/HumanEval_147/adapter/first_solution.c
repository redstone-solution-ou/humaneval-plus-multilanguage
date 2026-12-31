#include <stdint.h>

/* Number of ways to choose 3 elements out of m. */
static int64_t choose3(int64_t m)
{
    if (m < 3) {
        return 0;
    }
    return m * (m - 1) / 2 * (m - 2) / 3;
}

/**
 * You are given a positive integer n. Consider the integer array a of
 * length n whose elements, numbered from 1, are a[i] = i * i - i + 1
 * for each i (1 <= i <= n).
 *
 * Return the number of triples (a[i], a[j], a[k]) of a where i < j < k
 * and a[i] + a[j] + a[k] is a multiple of 3.
 *
 * Example:
 *   get_max_triples(5) returns 1
 *   Explanation:
 *     a = {1, 3, 7, 13, 21}
 *     The only valid triple is (1, 7, 13).
 */
int64_t get_max_triples(int64_t n)
{
    /* a[i] % 3 is 0 when i % 3 == 2, and 1 otherwise. A sum of three such
     * values is a multiple of 3 only when all the remainders are equal. */
    int64_t zeros = (n + 1) / 3;
    int64_t ones = n - zeros;
    return choose3(zeros) + choose3(ones);
}
