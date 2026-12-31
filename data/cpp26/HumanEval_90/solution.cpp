#include <cstdint>
#include <optional>
#include <stdexcept>
#include <vector>

/// You are given a vector of integers.
/// Write a function next_smallest() that returns the 2nd smallest element of
/// the vector. Equal elements count only once.
/// Return std::nullopt if there is no such element.
///
/// Examples:
///   next_smallest({1, 2, 3, 4, 5}) == 2
///   next_smallest({5, 1, 4, 3, 2}) == 2
///   next_smallest({}) == std::nullopt
///   next_smallest({1, 1}) == std::nullopt
std::optional<std::int64_t> next_smallest(const std::vector<std::int64_t>& lst) {
    std::optional<std::int64_t> smallest;
    std::optional<std::int64_t> second;
    for (const std::int64_t x : lst) {
        if (!smallest || x < *smallest) {
            second = smallest;
            smallest = x;
        } else if (x > *smallest && (!second || x < *second)) {
            second = x;
        }
    }
    return second;
}
