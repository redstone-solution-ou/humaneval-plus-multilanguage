#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given a vector of non-negative integers, return a sorted copy of it.
///
/// The copy is sorted in ascending order if the sum of the first and the last
/// element of the given vector is odd, and in descending order if that sum is
/// even.
///
/// Note:
/// - The given vector is not changed.
/// - The elements can be as large as the maximum of std::int64_t.
///
/// Examples:
/// - sort_array({}) returns {}
/// - sort_array({5}) returns {5}
/// - sort_array({2, 4, 3, 0, 1, 5}) returns {0, 1, 2, 3, 4, 5}
/// - sort_array({2, 4, 3, 0, 1, 5, 6}) returns {6, 5, 4, 3, 2, 1, 0}
std::vector<std::int64_t> sort_array(const std::vector<std::int64_t>& array) {
    throw std::logic_error("not implemented");
}
