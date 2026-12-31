#include <stdint.h>
#include <stdlib.h>

/*
 * You are given two positive integers n and m, and your task is to compute the
 * average of the integers from n through m (including n and m).
 * Round the answer to the nearest integer (a tie rounds to the even integer)
 * and convert that to binary, as a string with the prefix "0b".
 *
 * Returns a NUL-terminated string allocated with malloc, which the caller must
 * free. If n is greater than m, returns NULL.
 *
 * Examples:
 *   rounded_avg(1, 5)   => "0b11"
 *   rounded_avg(7, 5)   => NULL
 *   rounded_avg(10, 20) => "0b1111"
 *   rounded_avg(20, 33) => "0b11010"
 */
char *rounded_avg(int64_t n, int64_t m)
{
    (void)n;
    (void)m;
    return NULL;
}
