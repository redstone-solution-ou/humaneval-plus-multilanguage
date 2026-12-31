#include <stdint.h>

/*
 * Return the n-th Fibonacci number, where fib(0) is 0 and fib(1) is 1.
 *
 * n is non-negative and small enough for the result to fit in an int64_t
 * (0 <= n <= 92).
 *
 * Examples:
 *   fib(10) returns 55
 *   fib(1) returns 1
 *   fib(8) returns 21
 */
int64_t fib(int64_t n)
{
    if (n <= 0) {
        return 0;
    }

    int64_t prev = 0;
    int64_t curr = 1;
    for (int64_t i = 2; i <= n; i++) {
        int64_t next = prev + curr;
        prev = curr;
        curr = next;
    }
    return curr;
}
