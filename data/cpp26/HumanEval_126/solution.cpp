#include <algorithm>
#include <cstdint>
#include <ranges>
#include <stdexcept>
#include <tuple>
#include <vector>

/// Given a list of numbers, returns whether or not they are sorted
/// in ascending order. If the list has more than 1 duplicate of the same
/// number, returns false. Assume no negative numbers and only integers.
///
/// Examples:
///   is_sorted({5}) == true
///   is_sorted({1, 2, 3, 4, 5}) == true
///   is_sorted({1, 3, 2, 4, 5}) == false
///   is_sorted({1, 2, 3, 4, 5, 6}) == true
///   is_sorted({1, 2, 3, 4, 5, 6, 7}) == true
///   is_sorted({1, 3, 2, 4, 5, 6, 7}) == false
///   is_sorted({1, 2, 2, 3, 3, 4}) == true
///   is_sorted({1, 2, 2, 2, 3, 4}) == false
bool is_sorted(const std::vector<std::int64_t>& lst) {
    // In a sorted list, three equal numbers are always adjacent.
    return std::ranges::is_sorted(lst) &&
           std::ranges::none_of(lst | std::views::adjacent<3>, [](const auto& window) {
               return std::get<0>(window) == std::get<2>(window);
           });
}
