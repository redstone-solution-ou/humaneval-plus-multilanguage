#include <cstdint>
#include <stdexcept>

// Returns (a * b) % m without intermediate overflow.
static std::int64_t mul_mod(std::int64_t a, std::int64_t b, std::int64_t m) {
    return static_cast<std::int64_t>(static_cast<__int128>(a) * b % m);
}

/// Returns 2^n modulo p (be aware of numerics: 2^n itself may not fit in any
/// built-in integer type).
///
/// Preconditions: n >= 0 and p >= 1.
///
/// Examples:
///   modp(3, 5)      // returns 3
///   modp(1101, 101) // returns 2
///   modp(0, 101)    // returns 1
///   modp(3, 11)     // returns 8
///   modp(100, 101)  // returns 1
std::int64_t modp(std::int64_t n, std::int64_t p) {
    std::int64_t result = 1 % p;
    std::int64_t base = 2 % p;
    while (n > 0) {
        if (n & 1) {
            result = mul_mod(result, base, p);
        }
        base = mul_mod(base, base, p);
        n >>= 1;
    }
    return result;
}
