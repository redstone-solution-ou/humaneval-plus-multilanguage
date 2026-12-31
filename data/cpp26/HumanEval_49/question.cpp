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
    throw std::logic_error("not implemented");
}
