#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <stdexcept>
#include <string>
#include <string_view>

// Tells whether the decimal text is exactly halfway between two integers,
// that is, whether its fractional part is ".5" followed only by zeros.
static bool is_exact_half(std::string_view text) {
    if (!text.contains('.')) {
        return false;
    }
    while (text.ends_with('0')) {
        text.remove_suffix(1);
    }
    return text.ends_with(".5");
}

/// Returns the integer closest to the number that `value` represents.
///
/// If the number is equidistant from two integers, it is rounded away from
/// zero. The number is read with the precision of a `double`, and the result
/// always fits in a `std::int64_t`.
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
    const double number = std::strtod(value.c_str(), nullptr);
    // std::round rounds ties away from zero. A text that is not an exact tie
    // can still be read as one (0.49999999999999999999 is read as 0.5), so
    // such a number is not forced away from zero.
    const double rounded =
        is_exact_half(value) ? std::round(number) : std::nearbyint(number);
    return static_cast<std::int64_t>(rounded);
}
