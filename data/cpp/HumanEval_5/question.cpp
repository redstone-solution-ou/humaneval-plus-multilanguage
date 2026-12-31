#include <cstdint>
#include <stdexcept>
#include <vector>

/// Inserts the number `delimiter` between every two consecutive elements of
/// `numbers` and returns the resulting vector.
///
/// Examples:
///   intersperse({}, 4)        // returns {}
///   intersperse({1, 2, 3}, 4) // returns {1, 4, 2, 4, 3}
std::vector<std::int64_t> intersperse(const std::vector<std::int64_t>& numbers, std::int64_t delimiter) {
    throw std::logic_error("not implemented");
}
