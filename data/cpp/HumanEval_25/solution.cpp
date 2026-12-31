#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns the prime factors of the given integer, ordered from smallest to
/// largest.
///
/// Each factor is listed as many times as it appears in the factorization, so
/// the product of all the returned factors is equal to `n`.
///
/// Examples:
///   factorize(8)  returns {2, 2, 2}
///   factorize(25) returns {5, 5}
///   factorize(70) returns {2, 5, 7}
std::vector<std::int64_t> factorize(std::int64_t n) {
    std::vector<std::int64_t> factors;
    for (std::int64_t d = 2; d <= n / d; d += (d == 2 ? 1 : 2)) {
        while (n % d == 0) {
            factors.push_back(d);
            n /= d;
        }
    }
    if (n > 1) {
        factors.push_back(n);
    }
    return factors;
}
