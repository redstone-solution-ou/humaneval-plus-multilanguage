#include <cstdint>
#include <stdexcept>
#include <utility>

static bool is_palindrome(std::int64_t value) {
    std::int64_t reversed = 0;
    for (std::int64_t rest = value; rest > 0; rest /= 10) {
        reversed = reversed * 10 + rest % 10;
    }
    return reversed == value;
}

/// Given a positive integer n, returns a pair that has the number of even and
/// odd integer palindromes that fall within the range [1, n], inclusive.
///
/// Example 1:
///
///     even_odd_palindrome(3) returns {1, 2}
///     Explanation:
///     The integer palindromes are 1, 2, 3. One of them is even, and two of
///     them are odd.
///
/// Example 2:
///
///     even_odd_palindrome(12) returns {4, 6}
///     Explanation:
///     The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them
///     are even, and six of them are odd.
///
/// Notes:
///     1. 1 <= n <= 10^3
///     2. The first element of the returned pair is the number of even
///        palindromes, and the second is the number of odd palindromes.
std::pair<std::int64_t, std::int64_t> even_odd_palindrome(std::int64_t n) {
    std::int64_t even = 0;
    std::int64_t odd = 0;
    for (std::int64_t i = 1; i <= n; ++i) {
        if (is_palindrome(i)) {
            if (i % 2 == 0) {
                ++even;
            } else {
                ++odd;
            }
        }
    }
    return {even, odd};
}
