#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <stdexcept>
#include <string>

/// Takes a string representing a number and returns the closest integer to it.
/// If the number is equidistant from two integers, rounds it away from zero.
///
/// The number is read as a double, and the result fits in a 64-bit signed
/// integer.
///
/// Examples:
///   closest_integer("10")    returns 10
///   closest_integer("15.3")  returns 15
///
/// Note:
/// Rounding away from zero means that if the given number is equidistant from
/// two integers, the one you should return is the one that is the farthest
/// from zero. For example, closest_integer("14.5") should return 15 and
/// closest_integer("-14.5") should return -15.
std::int64_t closest_integer(const std::string& value) {
    // std::llround rounds halfway cases away from zero.
    return std::llround(std::strtod(value.c_str(), nullptr));
}
