#include <cstddef>
#include <cstdint>
#include <ranges>
#include <unordered_map>
#include <vector>

/// From a vector of integers, remove all elements that occur more than once.
/// Keep the order of the elements left the same as in the input.
///
/// Example:
///   remove_duplicates({1, 2, 3, 2, 4})  // returns {1, 3, 4}
std::vector<std::int64_t> remove_duplicates(const std::vector<std::int64_t>& numbers) {
    std::unordered_map<std::int64_t, std::size_t> counts;
    for (const auto n : numbers) {
        ++counts[n];
    }
    return numbers
        | std::views::filter([&counts](std::int64_t n) { return counts.at(n) == 1; })
        | std::ranges::to<std::vector>();
}
