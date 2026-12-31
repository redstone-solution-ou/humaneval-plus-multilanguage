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
    throw std::logic_error("not implemented");
}
