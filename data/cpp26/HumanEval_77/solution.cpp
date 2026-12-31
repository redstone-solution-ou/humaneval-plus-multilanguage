#include <cmath>
#include <cstdint>
#include <stdexcept>

/// Returns true if the integer `a` is the cube of some integer, and false
/// otherwise. `a` may be negative or zero, and any 64-bit value is valid.
///
/// Examples:
///   is_cube(1)   == true
///   is_cube(2)   == false
///   is_cube(-1)  == true
///   is_cube(64)  == true
///   is_cube(0)   == true
///   is_cube(180) == false
bool is_cube(std::int64_t a) {
    // Work on the magnitude as unsigned, so that INT64_MIN is handled too.
    const std::uint64_t bits = static_cast<std::uint64_t>(a);
    const std::uint64_t n = a < 0 ? std::uint64_t{0} - bits : bits;

    // n <= 2^63, so root <= 2^21 and root^3 fits in 64 unsigned bits.
    const auto root = static_cast<std::uint64_t>(
        std::llround(std::cbrt(static_cast<double>(n))));
    return root * root * root == n;
}
