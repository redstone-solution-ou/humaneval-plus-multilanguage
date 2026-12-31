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
    if (n > m) {
        return NULL;
    }

    /* The average of consecutive integers is the midpoint of n and m. */
    int64_t diff = m - n;
    int64_t avg = n + diff / 2;
    if (diff % 2 != 0 && avg % 2 != 0) {
        avg++; /* a tie: round to the even integer */
    }

    uint64_t value = (uint64_t)avg;
    size_t digits = 1;
    for (uint64_t rest = value >> 1; rest != 0; rest >>= 1) {
        digits++;
    }

    char *result = malloc(digits + 3);
    if (result == NULL) {
        abort();
    }
    result[0] = '0';
    result[1] = 'b';
    for (size_t i = 0; i < digits; i++) {
        result[1 + digits - i] = (char)('0' + (int)((value >> i) & 1u));
    }
    result[digits + 2] = '\0';
    return result;
}
