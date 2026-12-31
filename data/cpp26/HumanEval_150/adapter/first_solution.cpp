#include <cstdint>
#include <stdexcept>

static constexpr bool is_prime(std::int64_t n) {
    if (n < 2) {
        return false;
    }
    if (n % 2 == 0) {
        return n == 2;
    }
    for (std::int64_t d = 3; d <= n / d; d += 2) {
        if (n % d == 0) {
            return false;
        }
    }
    return true;
}

/// Returns the value of `x` if `n` is a prime number, and the value of `y`
/// otherwise.
///
/// Examples:
///   x_or_y(7, 34, 12) == 34
///   x_or_y(15, 8, 5) == 5
std::int64_t x_or_y(std::int64_t n, std::int64_t x, std::int64_t y) {
    return is_prime(n) ? x : y;
}
