#include <cstdint>
#include <map>
#include <ranges>
#include <stdexcept>
#include <vector>

/// Returns the greatest integer that is greater than zero and whose frequency
/// in `lst` is greater than or equal to the value of the integer itself.
///
/// The frequency of an integer is the number of times it appears in `lst`.
/// `lst` is a non-empty vector of positive integers.
/// If no such value exists, returns -1.
///
/// Examples:
///     search({4, 1, 2, 2, 3, 1}) == 2
///     search({1, 2, 2, 3, 3, 3, 4, 4, 4}) == 3
///     search({5, 5, 4, 4, 4}) == -1
std::int64_t search(const std::vector<std::int64_t>& lst) {
    std::map<std::int64_t, std::int64_t> frequency;
    for (const auto value : lst) {
        ++frequency[value];
    }
    for (const auto& [value, count] : frequency | std::views::reverse) {
        if (value > 0 && count >= value) {
            return value;
        }
    }
    return -1;
}
