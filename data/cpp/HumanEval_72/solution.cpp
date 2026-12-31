#include <algorithm>
#include <cstdint>
#include <numeric>
#include <stdexcept>
#include <vector>

/// Returns true if the object q will fly, and false otherwise.
///
/// The object q will fly if it is balanced (its elements form a palindrome)
/// and the sum of its elements is less than or equal to the maximum possible
/// weight w.
///
/// Examples:
///   will_it_fly({1, 2}, 5) returns false
///   // 1+2 is less than the maximum possible weight, but it's unbalanced.
///
///   will_it_fly({3, 2, 3}, 1) returns false
///   // It's balanced, but 3+2+3 is more than the maximum possible weight.
///
///   will_it_fly({3, 2, 3}, 9) returns true
///   // 3+2+3 is less than the maximum possible weight, and it's balanced.
///
///   will_it_fly({3}, 5) returns true
///   // 3 is less than the maximum possible weight, and it's balanced.
bool will_it_fly(const std::vector<std::int64_t>& q, std::int64_t w) {
    const auto half = static_cast<std::ptrdiff_t>(q.size() / 2);
    if (!std::equal(q.begin(), q.begin() + half, q.rbegin())) {
        return false;
    }
    return std::accumulate(q.begin(), q.end(), std::int64_t{0}) <= w;
}
