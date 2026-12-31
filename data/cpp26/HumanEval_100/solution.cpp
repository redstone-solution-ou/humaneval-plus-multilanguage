#include <cstdint>
#include <stdexcept>
#include <vector>

/// Builds a pile of `n` levels of stones, for a positive integer `n`.
///
/// The first level has `n` stones. The number of stones in the next level is:
///   - the next odd number if `n` is odd.
///   - the next even number if `n` is even.
///
/// Returns the number of stones in each level, where the element at index `i`
/// is the number of stones in level `i + 1`.
///
/// Examples:
///   make_a_pile(3) returns {3, 5, 7}
std::vector<std::int64_t> make_a_pile(std::int64_t n) {
    std::vector<std::int64_t> levels;
    for (std::int64_t i = 0; i < n; ++i) {
        levels.push_back(n + 2 * i);
    }
    return levels;
}
