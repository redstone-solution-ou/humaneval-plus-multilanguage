#include <cstdint>
#include <limits>
#include <unordered_set>
#include <vector>

/// Takes a list of integers and returns true if there are two distinct
/// elements in the list (elements at two different positions) that sum to
/// zero, and false otherwise.
///
/// Examples:
///   pairs_sum_to_zero({1, 3, 5, 0})         // false
///   pairs_sum_to_zero({1, 3, -2, 1})        // false
///   pairs_sum_to_zero({1, 2, 3, 7})         // false
///   pairs_sum_to_zero({2, 4, -5, 3, 5, 7})  // true
///   pairs_sum_to_zero({1})                  // false
bool pairs_sum_to_zero(const std::vector<std::int64_t>& l) {
    std::unordered_set<std::int64_t> seen;
    for (const std::int64_t x : l) {
        // The minimum value has no representable opposite, so it has no partner.
        if (x == std::numeric_limits<std::int64_t>::min()) {
            continue;
        }
        if (seen.contains(-x)) {
            return true;
        }
        seen.insert(x);
    }
    return false;
}
