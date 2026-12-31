#include <cmath>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns the sum of the squares of the given numbers, where each number is
/// first rounded up to the nearest integer (its ceiling).
///
/// The sum of an empty vector is 0.
///
/// Examples:
///   sum_squares({1.0, 2.0, 3.0})      returns 14
///   sum_squares({1.0, 4.0, 9.0})      returns 98
///   sum_squares({1.0, 3.0, 5.0, 7.0}) returns 84
///   sum_squares({1.4, 4.2, 0.0})      returns 29
///   sum_squares({-2.4, 1.0, 1.0})     returns 6
std::int64_t sum_squares(const std::vector<double>& numbers) {
    std::int64_t total = 0;
    for (const double number : numbers) {
        const auto rounded = static_cast<std::int64_t>(std::ceil(number));
        total += rounded * rounded;
    }
    return total;
}
