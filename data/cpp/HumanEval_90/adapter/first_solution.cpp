#include <cstdint>
#include <optional>
#include <stdexcept>
#include <vector>

/// Returns the 2nd smallest element of a list of integers.
///
/// Equal elements count once: the result is the smallest value that is
/// strictly greater than the minimum of the list.
///
/// @param numbers The list of integers, possibly empty.
/// @return The 2nd smallest element, or std::nullopt if there is no such
///         element.
///
/// Examples:
///   next_smallest({1, 2, 3, 4, 5}) == 2
///   next_smallest({5, 1, 4, 3, 2}) == 2
///   next_smallest({}) == std::nullopt
///   next_smallest({1, 1}) == std::nullopt
std::optional<std::int64_t> next_smallest(const std::vector<std::int64_t>& numbers) {
    std::optional<std::int64_t> smallest;
    std::optional<std::int64_t> second;
    for (const std::int64_t n : numbers) {
        if (!smallest || n < *smallest) {
            second = smallest;
            smallest = n;
        } else if (n > *smallest && (!second || n < *second)) {
            second = n;
        }
    }
    return second;
}
