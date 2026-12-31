#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns a vector with the elements of `l` incremented by 1.
///
/// Examples:
///   incr_list({1, 2, 3}) returns {2, 3, 4}
///   incr_list({5, 3, 5, 2, 3, 3, 9, 0, 123}) returns {6, 4, 6, 3, 4, 4, 10, 1, 124}
std::vector<std::int64_t> incr_list(const std::vector<std::int64_t>& l) {
    std::vector<std::int64_t> result;
    result.reserve(l.size());
    for (std::int64_t x : l) {
        result.push_back(x + 1);
    }
    return result;
}
