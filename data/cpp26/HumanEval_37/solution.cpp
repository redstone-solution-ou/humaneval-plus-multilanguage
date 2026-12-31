#include <algorithm>
#include <concepts>
#include <cstdint>
#include <ranges>
#include <stdexcept>
#include <vector>

/// Takes a vector `l` and returns a vector of the same size that is identical
/// to `l` at the odd indices, while its values at the even indices are the
/// values at the even indices of `l`, but sorted in ascending order.
///
/// Indices are zero-based. The element type is an integer or floating-point
/// type, such as std::int64_t or double.
///
/// Examples:
///   sort_even(std::vector<std::int64_t>{1, 2, 3})    // returns {1, 2, 3}
///   sort_even(std::vector<std::int64_t>{5, 6, 3, 4}) // returns {3, 6, 5, 4}
template <std::totally_ordered T>
std::vector<T> sort_even(std::vector<T> l) {
    std::ranges::sort(l | std::views::stride(2));
    return l;
}
