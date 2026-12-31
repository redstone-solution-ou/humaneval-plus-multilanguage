#include <cstdint>
#include <stdexcept>
#include <vector>

/// Transforms the entries of a list of integers by index and returns their sum.
///
/// Each entry whose index (0-based) is a multiple of 3 is squared. Each entry
/// whose index is a multiple of 4 and not a multiple of 3 is cubed. The entries
/// whose indexes are not a multiple of 3 or 4 are left unchanged. The function
/// returns the sum of all the resulting entries.
///
/// The result is guaranteed to fit in a 64-bit signed integer.
///
/// Examples:
///   sum_squares({1, 2, 3}) returns 6
///   sum_squares({}) returns 0
///   sum_squares({-1, -5, 2, -1, -5}) returns -126
std::int64_t sum_squares(const std::vector<std::int64_t>& lst) {
    throw std::logic_error("not implemented");
}
