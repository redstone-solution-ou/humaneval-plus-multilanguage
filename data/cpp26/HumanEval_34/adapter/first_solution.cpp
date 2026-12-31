#include <algorithm>
#include <concepts>
#include <stdexcept>
#include <string>
#include <vector>

/// Returns the unique elements of a vector, sorted in ascending order.
///
/// The element type `T` is any totally ordered type, for example
/// `std::int64_t`, `double` or `std::string`.
///
/// Examples:
///   unique(std::vector<std::int64_t>{5, 3, 5, 2, 3, 3, 9, 0, 123})
///     // returns {0, 2, 3, 5, 9, 123}
template <std::totally_ordered T>
std::vector<T> unique(std::vector<T> l) {
    std::ranges::sort(l);
    const auto duplicates = std::ranges::unique(l);
    l.erase(duplicates.begin(), duplicates.end());
    return l;
}
