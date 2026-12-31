#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns the sum of the squares of the numbers in `lst`, where each number
/// is first rounded up to the nearest integer (ceiling).
///
/// The sum of an empty list is 0.
///
/// Examples:
///   sum_squares({1, 2, 3})     // returns 14
///   sum_squares({1, 4, 9})     // returns 98
///   sum_squares({1, 3, 5, 7})  // returns 84
///   sum_squares({1.4, 4.2, 0}) // returns 29
///   sum_squares({-2.4, 1, 1})  // returns 6
std::int64_t sum_squares(const std::vector<double>& lst) {
    throw std::logic_error("not implemented");
}
