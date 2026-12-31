#include <cstddef>
#include <cstdint>
#include <vector>

/// Checks whether three elements of a list of integers sum to zero.
///
/// The three elements must be at distinct positions in the list; their values
/// may be equal.
///
/// @param numbers The integers to search.
/// @return true if there are three distinct elements in `numbers` that sum to
///         zero, and false otherwise.
///
/// Examples:
///   triples_sum_to_zero({1, 3, 5, 0})         // returns false
///   triples_sum_to_zero({1, 3, -2, 1})        // returns true
///   triples_sum_to_zero({1, 2, 3, 7})         // returns false
///   triples_sum_to_zero({2, 4, -5, 3, 9, 7})  // returns true
///   triples_sum_to_zero({1})                  // returns false
bool triples_sum_to_zero(const std::vector<std::int64_t>& numbers) {
    const std::size_t n = numbers.size();
    for (std::size_t i = 0; i < n; ++i) {
        for (std::size_t j = i + 1; j < n; ++j) {
            for (std::size_t k = j + 1; k < n; ++k) {
                if (numbers[i] + numbers[j] + numbers[k] == 0) {
                    return true;
                }
            }
        }
    }
    return false;
}
