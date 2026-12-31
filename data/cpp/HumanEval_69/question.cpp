#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns the greatest integer that is greater than zero and whose frequency
/// in `lst` is greater than or equal to the value of the integer itself.
///
/// The frequency of an integer is the number of times it appears in the vector.
/// If no such value exists, returns -1.
///
/// @param lst a non-empty vector of positive integers
///
/// Examples:
///   search({4, 1, 2, 2, 3, 1}) == 2
///   search({1, 2, 2, 3, 3, 3, 4, 4, 4}) == 3
///   search({5, 5, 4, 4, 4}) == -1
std::int64_t search(const std::vector<std::int64_t>& lst) {
    throw std::logic_error("not implemented");
}
