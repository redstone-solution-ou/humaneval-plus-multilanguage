#include <cstdint>
#include <stdexcept>
#include <tuple>

/// Given an integer, returns a tuple that has the number of even and odd
/// decimal digits respectively. The sign of the number is ignored.
///
/// Examples:
///   even_odd_count(-12) returns {1, 1}
///   even_odd_count(123) returns {1, 2}
std::tuple<int, int> even_odd_count(std::int64_t num) {
    int even = 0;
    int odd = 0;
    // The remainder keeps the sign of num, so num is never negated: this is
    // safe for the minimum int64 value. The do-while counts the digit of 0.
    do {
        if (num % 10 % 2 == 0) {
            ++even;
        } else {
            ++odd;
        }
        num /= 10;
    } while (num != 0);
    return {even, odd};
}
