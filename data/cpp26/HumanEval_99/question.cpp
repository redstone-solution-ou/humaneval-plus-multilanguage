#include <cstdint>
#include <stdexcept>
#include <string>

/// Returns the integer closest to the number that `value` represents.
///
/// If the number is equidistant from two integers, it is rounded away from
/// zero. The result always fits in a `std::int64_t`.
///
/// Examples:
/// @code
/// closest_integer("10")    // returns 10
/// closest_integer("15.3")  // returns 15
/// @endcode
///
/// @note Rounding away from zero means that if the given number is
/// equidistant from two integers, the one to return is the one that is the
/// farthest from zero. For example, `closest_integer("14.5")` should return
/// 15 and `closest_integer("-14.5")` should return -15.
std::int64_t closest_integer(const std::string& value) {
    throw std::logic_error("not implemented");
}
