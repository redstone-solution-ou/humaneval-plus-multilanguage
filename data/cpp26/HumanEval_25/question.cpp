#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns the prime factors of the given integer, ordered from smallest to
/// largest.
///
/// Each factor is listed as many times as it appears in the factorization, so
/// that `n` is equal to the product of all the returned factors.
///
/// Examples:
///   factorize(8)  returns {2, 2, 2}
///   factorize(25) returns {5, 5}
///   factorize(70) returns {2, 5, 7}
std::vector<std::int64_t> factorize(std::int64_t n) {
    throw std::logic_error("not implemented");
}
