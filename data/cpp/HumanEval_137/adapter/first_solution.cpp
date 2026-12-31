#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <optional>
#include <stdexcept>
#include <string>
#include <variant>

/// An integer, a floating-point number, or a string representing a real number.
using Value = std::variant<std::int64_t, double, std::string>;

static double to_real(const Value& v) {
    if (const auto* i = std::get_if<std::int64_t>(&v)) {
        return static_cast<double>(*i);
    }
    if (const auto* d = std::get_if<double>(&v)) {
        return *d;
    }
    std::string text = std::get<std::string>(v);
    std::replace(text.begin(), text.end(), ',', '.');
    return std::strtod(text.c_str(), nullptr);
}

/// Takes two values, each an integer, a floating-point number, or a string
/// representing a real number, and returns the larger one in its original type
/// (the same alternative of the variant, with its value unchanged).
/// Returns std::nullopt if the values are numerically equal.
///
/// Note: if a real number is represented as a string, the decimal separator
/// might be '.' or ','.
///
/// Examples:
///   compare_one(1, 2.5)      returns 2.5
///   compare_one(1, "2,3")    returns "2,3"
///   compare_one("5,1", "6")  returns "6"
///   compare_one("1", 1)      returns std::nullopt
std::optional<Value> compare_one(const Value& a, const Value& b) {
    const double x = to_real(a);
    const double y = to_real(b);
    if (x == y) {
        return std::nullopt;
    }
    return x > y ? a : b;
}
