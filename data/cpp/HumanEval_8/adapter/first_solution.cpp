#include <cstdint>
#include <stdexcept>
#include <tuple>
#include <vector>

/// Returns a tuple consisting of the sum and the product of all the integers
/// in a vector.
///
/// The empty sum is equal to 0 and the empty product is equal to 1.
/// The final sum and product fit in a std::int64_t.
///
/// Examples:
///   sum_product({})           // returns {0, 1}
///   sum_product({1, 2, 3, 4}) // returns {10, 24}
std::tuple<std::int64_t, std::int64_t> sum_product(const std::vector<std::int64_t>& numbers) {
    // Unsigned arithmetic wraps modulo 2^64, so an intermediate product that
    // is too large (for example before a zero) is not undefined behavior.
    std::uint64_t sum = 0;
    std::uint64_t product = 1;
    for (const std::int64_t n : numbers) {
        sum += static_cast<std::uint64_t>(n);
        product *= static_cast<std::uint64_t>(n);
    }
    return {static_cast<std::int64_t>(sum), static_cast<std::int64_t>(product)};
}
