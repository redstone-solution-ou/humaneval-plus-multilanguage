#include <algorithm>
#include <cstdint>
#include <iterator>
#include <set>
#include <stdexcept>
#include <vector>

/// Returns the sorted unique common elements of two vectors.
///
/// Examples:
///   common({1, 4, 3, 34, 653, 2, 5}, {5, 7, 1, 5, 9, 653, 121})  // returns {1, 5, 653}
///   common({5, 3, 2, 8}, {3, 2})                                 // returns {2, 3}
std::vector<std::int64_t> common(const std::vector<std::int64_t>& l1, const std::vector<std::int64_t>& l2) {
    const std::set<std::int64_t> s1(l1.begin(), l1.end());
    const std::set<std::int64_t> s2(l2.begin(), l2.end());
    std::vector<std::int64_t> result;
    std::set_intersection(s1.begin(), s1.end(), s2.begin(), s2.end(), std::back_inserter(result));
    return result;
}
