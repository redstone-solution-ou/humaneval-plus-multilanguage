#include <cstdint>
#include <stdexcept>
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
    throw std::logic_error("not implemented");
}
