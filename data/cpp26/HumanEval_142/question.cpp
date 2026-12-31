#include <cstdint>
#include <stdexcept>
#include <vector>

/// Transforms the entries of a list of integers by index and returns their sum.
///
/// For each entry of `lst` (indexes start at 0):
///   - if its index is a multiple of 3, the entry is squared;
///   - if its index is a multiple of 4 and not a multiple of 3, the entry is
///     cubed;
///   - otherwise, the entry is left unchanged.
///
/// Returns the sum of all the resulting entries. The cube of an entry may not
/// fit in 64 bits, so the sum is computed and returned as a 128-bit integer.
///
/// Examples:
///   sum_squares({1, 2, 3}) returns 6
///   sum_squares({}) returns 0
///   sum_squares({-1, -5, 2, -1, -5}) returns -126
__int128 sum_squares(const std::vector<std::int64_t>& lst) {
    throw std::logic_error("not implemented");
}
