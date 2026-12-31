#include <stdint.h>

/*
 * The Fib4 number sequence is a sequence similar to the Fibonacci sequence
 * that is defined as follows:
 *   fib4(0) -> 0
 *   fib4(1) -> 0
 *   fib4(2) -> 2
 *   fib4(3) -> 0
 *   fib4(n) -> fib4(n-1) + fib4(n-2) + fib4(n-3) + fib4(n-4)
 *
 * Efficiently compute and return the n-th element of the fib4 number
 * sequence. Do not use recursion.
 *
 * n is non-negative, and the result always fits in an int64_t.
 *
 * Examples:
 *   fib4(5) returns 4
 *   fib4(6) returns 8
 *   fib4(7) returns 14
 */
int64_t fib4(int64_t n)
{
    /* last[i % 4] holds fib4(i) for the four most recent values of i. */
    int64_t last[4] = {0, 0, 2, 0};

    for (int64_t i = 4; i <= n; i++) {
        last[i % 4] = last[0] + last[1] + last[2] + last[3];
    }
    return last[n % 4];
}
