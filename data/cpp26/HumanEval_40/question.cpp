#include <cstdint>
#include <stdexcept>
#include <vector>

/// Checks whether three elements of `numbers` sum to zero.
///
/// Returns true if there are three elements at distinct positions in
/// `numbers` whose sum is zero, and false otherwise.
///
/// Examples:
///   triples_sum_to_zero({1, 3, 5, 0}) == false
///   triples_sum_to_zero({1, 3, -2, 1}) == true
///   triples_sum_to_zero({1, 2, 3, 7}) == false
///   triples_sum_to_zero({2, 4, -5, 3, 9, 7}) == true
///   triples_sum_to_zero({1}) == false
bool triples_sum_to_zero(const std::vector<std::int64_t>& numbers) {
    throw std::logic_error("not implemented");
}
