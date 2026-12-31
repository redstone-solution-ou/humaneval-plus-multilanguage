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
    throw std::logic_error("not implemented");
}
