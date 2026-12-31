#include <stdint.h>
#include <stdlib.h>

/* The number of even and of odd integer palindromes in a range. */
typedef struct {
    int64_t even;
    int64_t odd;
} even_odd_count_t;

even_odd_count_t even_odd_palindrome(int64_t n);

/*
 * Given a positive integer n, return the number of even and odd integer
 * palindromes that fall within the range [1, n], inclusive.
 *
 * Example 1:
 *
 *     even_odd_palindrome(3) returns {.even = 1, .odd = 2}
 *     Explanation:
 *     The integer palindromes are 1, 2, 3. One of them is even, and two of
 *     them are odd.
 *
 * Example 2:
 *
 *     even_odd_palindrome(12) returns {.even = 4, .odd = 6}
 *     Explanation:
 *     The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them
 *     are even, and six of them are odd.
 *
 * Notes:
 *     1. 1 <= n <= 1000
 *     2. The returned structure has the number of even and odd integer
 *        palindromes in the members even and odd respectively.
 */
even_odd_count_t even_odd_palindrome(int64_t n)
{
    (void)n;
    abort();
}
