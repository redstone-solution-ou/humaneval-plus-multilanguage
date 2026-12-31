#include <cstdint>
#include <stdexcept>
#include <vector>

/**
 * @brief Checks whether two distinct elements of a list of integers sum to zero.
 *
 * Two elements are distinct when they are at different positions in the
 * vector; their values may be equal.
 *
 * @param numbers The integers to examine.
 * @return true if there are two distinct elements in numbers that sum to zero,
 *         and false otherwise.
 *
 * Examples:
 *   pairs_sum_to_zero({1, 3, 5, 0})         // returns false
 *   pairs_sum_to_zero({1, 3, -2, 1})        // returns false
 *   pairs_sum_to_zero({1, 2, 3, 7})         // returns false
 *   pairs_sum_to_zero({2, 4, -5, 3, 5, 7})  // returns true
 *   pairs_sum_to_zero({1})                  // returns false
 */
bool pairs_sum_to_zero(const std::vector<std::int64_t>& numbers) {
    throw std::logic_error("not implemented");
}
