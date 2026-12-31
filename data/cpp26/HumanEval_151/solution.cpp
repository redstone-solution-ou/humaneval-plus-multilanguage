#include <cstdint>
#include <stdexcept>
#include <variant>
#include <vector>

// A number of the list: either an integer or a floating-point value.
using Number = std::variant<std::int64_t, double>;

/// Given a list of numbers, returns the sum of squares of the numbers
/// in the list that are odd. Ignores numbers that are negative or not integers.
/// A number that is held as a `double` is not an integer, even if its
/// fractional part is zero (for example `3.0`).
///
/// double_the_difference({1, 3, 2, 0}) == 1 + 9 + 0 + 0 == 10
/// double_the_difference({-1, -2, 0}) == 0
/// double_the_difference({9, -2}) == 81
/// double_the_difference({0}) == 0
///
/// If the input list is empty, returns 0.
std::int64_t double_the_difference(const std::vector<Number>& lst) {
    std::int64_t sum = 0;
    for (const Number& number : lst) {
        if (const auto* n = std::get_if<std::int64_t>(&number); n && *n > 0 && *n % 2 != 0) {
            sum += *n * *n;
        }
    }
    return sum;
}
