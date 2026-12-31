#include <cstdint>
#include <stdexcept>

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
    throw std::logic_error("not implemented");
}
