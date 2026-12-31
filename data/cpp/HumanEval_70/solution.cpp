#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns the integers of `lst` in "strange" order.
///
/// Strange sorting starts with the minimum value, then takes the maximum of
/// the remaining integers, then the minimum of the remaining ones, and so on.
///
/// Examples:
///   strange_sort_list({1, 2, 3, 4}) returns {1, 4, 2, 3}
///   strange_sort_list({5, 5, 5, 5}) returns {5, 5, 5, 5}
///   strange_sort_list({}) returns {}
std::vector<std::int64_t> strange_sort_list(std::vector<std::int64_t> lst) {
    std::sort(lst.begin(), lst.end());
    std::vector<std::int64_t> result;
    result.reserve(lst.size());
    std::size_t lo = 0;
    std::size_t hi = lst.size();
    bool take_min = true;
    while (lo < hi) {
        if (take_min) {
            result.push_back(lst[lo++]);
        } else {
            result.push_back(lst[--hi]);
        }
        take_min = !take_min;
    }
    return result;
}
