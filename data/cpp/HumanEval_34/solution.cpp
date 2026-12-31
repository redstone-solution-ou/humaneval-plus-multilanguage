#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns the sorted unique elements of a vector.
///
/// Example:
///   unique({5, 3, 5, 2, 3, 3, 9, 0, 123})  // returns {0, 2, 3, 5, 9, 123}
std::vector<std::int64_t> unique(std::vector<std::int64_t> l) {
    std::sort(l.begin(), l.end());
    l.erase(std::unique(l.begin(), l.end()), l.end());
    return l;
}
