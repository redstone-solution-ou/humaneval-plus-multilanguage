#include <cstdint>
#include <stdexcept>

/// Evaluates whether the given number `n` can be written as the sum of
/// exactly 4 positive even numbers.
///
/// Examples:
///   is_equal_to_sum_even(4) == false
///   is_equal_to_sum_even(6) == false
///   is_equal_to_sum_even(8) == true
bool is_equal_to_sum_even(std::int64_t n) {
    // The smallest such sum is 2 + 2 + 2 + 2 = 8, and any larger even number
    // is reached by increasing one of the terms.
    return n >= 8 && n % 2 == 0;
}
