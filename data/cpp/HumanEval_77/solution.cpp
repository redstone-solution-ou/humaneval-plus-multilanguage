#include <cmath>
#include <cstdint>
#include <stdexcept>

/// Returns true if the integer `a` is the cube of some integer, and false
/// otherwise. Negative numbers can be cubes too, since (-1)^3 == -1.
///
/// `a` can be any 64-bit signed integer.
///
/// Examples:
///   is_cube(1)   // returns true
///   is_cube(2)   // returns false
///   is_cube(-1)  // returns true
///   is_cube(64)  // returns true
///   is_cube(0)   // returns true
///   is_cube(180) // returns false
bool is_cube(std::int64_t a) {
    // Work on the magnitude as unsigned, so that INT64_MIN is handled and
    // the cube below (at most 2^63) cannot overflow.
    const std::uint64_t magnitude =
        a < 0 ? std::uint64_t{0} - static_cast<std::uint64_t>(a)
              : static_cast<std::uint64_t>(a);
    const auto root = static_cast<std::uint64_t>(
        std::llround(std::cbrt(static_cast<double>(magnitude))));
    return root * root * root == magnitude;
}
