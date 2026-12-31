#include <cstdint>
#include <stdexcept>

/// Returns 2^n modulo p (be aware of numerics).
///
/// Examples:
///   modp(3, 5) == 3
///   modp(1101, 101) == 2
///   modp(0, 101) == 1
///   modp(3, 11) == 8
///   modp(100, 101) == 1
std::int64_t modp(std::int64_t n, std::int64_t p) {
    // Square-and-multiply. For n == 0 the loop does not run and the result
    // is the empty product 1, reduced modulo p (0 when p == 1).
    std::int64_t result = 1 % p;
    std::int64_t base = 2 % p;
    while (n > 0) {
        if (n % 2 == 1) {
            result = result * base % p;
        }
        base = base * base % p;
        n /= 2;
    }
    return result;
}
