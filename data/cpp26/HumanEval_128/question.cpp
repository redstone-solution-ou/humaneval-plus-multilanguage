#include <cstdint>
#include <optional>
#include <stdexcept>
#include <vector>

/// Returns the sum of the magnitudes of the integers in `arr`, multiplied by
/// the product of the signs of all the numbers in `arr`, where each sign is
/// represented by 1, -1 or 0.
///
/// Returns `std::nullopt` if `arr` is empty.
///
/// Examples:
///   prod_signs({1, 2, 2, -4}) == -9
///   prod_signs({0, 1}) == 0
///   prod_signs({}) == std::nullopt
std::optional<std::int64_t> prod_signs(const std::vector<std::int64_t>& arr) {
    throw std::logic_error("not implemented");
}
