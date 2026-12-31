#include <cstdint>
#include <stdexcept>
#include <utility>

/// Given an integer, returns a pair that holds the number of its even and odd
/// decimal digits, respectively. The sign is not a digit.
///
/// Examples:
///   even_odd_count(-12) == std::pair{1, 1}
///   even_odd_count(123) == std::pair{1, 2}
std::pair<int, int> even_odd_count(std::int64_t num) {
    int even = 0;
    int odd = 0;
    // The parity of num is the parity of its last digit. Dividing without
    // negating first keeps the minimum value of int64_t safe, and the do-while
    // loop counts the single digit of 0.
    do {
        if (num % 2 == 0) {
            ++even;
        } else {
            ++odd;
        }
        num /= 10;
    } while (num != 0);
    return {even, odd};
}
