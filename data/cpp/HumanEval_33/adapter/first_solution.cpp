#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Takes a vector l and returns a vector l' such that l' is identical to l at
/// the indices that are not divisible by three, while its values at the indices
/// that are divisible by three are equal to the values of l at the
/// corresponding indices, but sorted in ascending order. Indices start at 0.
///
/// Examples:
///   sort_third({1, 2, 3}) returns {1, 2, 3}
///   sort_third({5, 6, 3, 4, 8, 9, 2}) returns {2, 6, 3, 4, 8, 9, 5}
std::vector<std::int64_t> sort_third(const std::vector<std::int64_t>& l) {
    std::vector<std::int64_t> thirds;
    for (std::size_t i = 0; i < l.size(); i += 3) {
        thirds.push_back(l[i]);
    }
    std::sort(thirds.begin(), thirds.end());

    std::vector<std::int64_t> result = l;
    for (std::size_t i = 0; i < thirds.size(); ++i) {
        result[3 * i] = thirds[i];
    }
    return result;
}
