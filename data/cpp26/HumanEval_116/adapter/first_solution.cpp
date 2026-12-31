#include <algorithm>
#include <bit>
#include <cstdint>
#include <functional>
#include <utility>
#include <vector>

// Number of ones in the binary representation of the absolute value.
static int count_ones(std::int64_t value) {
    const auto bits = static_cast<std::uint64_t>(value);
    return std::popcount(value < 0 ? std::uint64_t{0} - bits : bits);
}

/// Sorts an array of integers in ascending order of the number of ones in
/// their binary representation. Integers with the same number of ones are
/// sorted by their decimal value, in ascending order.
///
/// For a negative integer, count the ones in the binary representation of its
/// absolute value (for example, -5 has two ones, like 5).
///
/// Examples:
///   sort_array({1, 5, 2, 3, 4})      // returns {1, 2, 4, 3, 5}
///   sort_array({-2, -3, -4, -5, -6}) // returns {-4, -2, -6, -5, -3}
///   sort_array({1, 0, 2, 3, 4})      // returns {0, 1, 2, 4, 3}
std::vector<std::int64_t> sort_array(std::vector<std::int64_t> arr) {
    std::ranges::sort(arr, std::ranges::less{}, [](std::int64_t value) {
        return std::pair<int, std::int64_t>{count_ones(value), value};
    });
    return arr;
}
