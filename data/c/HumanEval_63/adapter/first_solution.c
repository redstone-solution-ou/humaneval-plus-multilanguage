#include <stdint.h>

/*
 * The FibFib number sequence is a sequence similar to the Fibonacci sequence
 * that's defined as follows:
 *
 *     fibfib(0) == 0
 *     fibfib(1) == 0
 *     fibfib(2) == 1
 *     fibfib(n) == fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)
 *
 * Write a function to efficiently compute the n-th element of the FibFib
 * number sequence.
 *
 * n is non-negative. The result can exceed 64 bits, so it is returned as an
 * __int128 (a GCC extension); n is always small enough for the result to fit.
 *
 * Examples:
 *     fibfib(1) returns 0
 *     fibfib(5) returns 4
 *     fibfib(8) returns 24
 */
__int128 fibfib(int64_t n)
{
    if (n < 2) {
        return 0;
    }

    __int128 a = 0;
    __int128 b = 0;
    __int128 c = 1;
    for (int64_t i = 3; i <= n; i++) {
        __int128 next = a + b + c;
        a = b;
        b = c;
        c = next;
    }
    return c;
}
