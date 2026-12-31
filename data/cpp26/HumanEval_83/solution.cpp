#include <cstdint>
#include <stdexcept>

/// Given a positive integer `n`, returns the count of the `n`-digit positive
/// integers that start or end with 1.
///
/// The result is guaranteed to fit in a `std::int64_t` (that is, `n <= 19`).
std::int64_t starts_one_ends(std::int64_t n) {
    if (n == 1) {
        return 1;
    }
    // Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
    // The total is 18 * 10^(n-2).
    std::int64_t count = 18;
    for (std::int64_t i = 2; i < n; ++i) {
        count *= 10;
    }
    return count;
}
