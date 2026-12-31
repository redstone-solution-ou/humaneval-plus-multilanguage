#include <algorithm>
#include <cstdint>
#include <functional>
#include <stdexcept>
#include <tuple>
#include <vector>

/// For a given vector of integers, return a tuple consisting of the sum and
/// the product of all the integers in the vector.
/// The empty sum should be equal to 0 and the empty product should be equal to 1.
/// The sum and the product are guaranteed to fit in std::int64_t.
///
/// Examples:
///   sum_product({})           returns {0, 1}
///   sum_product({1, 2, 3, 4}) returns {10, 24}
std::tuple<std::int64_t, std::int64_t> sum_product(const std::vector<std::int64_t>& numbers) {
    const std::int64_t sum = std::ranges::fold_left(numbers, std::int64_t{0}, std::plus{});
    // A zero makes the product 0, even if the other factors would overflow.
    if (std::ranges::contains(numbers, std::int64_t{0})) {
        return {sum, 0};
    }
    const std::int64_t product = std::ranges::fold_left(numbers, std::int64_t{1}, std::multiplies{});
    return {sum, product};
}
