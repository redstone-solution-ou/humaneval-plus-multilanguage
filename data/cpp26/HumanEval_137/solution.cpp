#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <optional>
#include <stdexcept>
#include <string>
#include <type_traits>
#include <variant>

/// A real number, given as an integer, a floating-point number, or a string.
using Value = std::variant<std::int64_t, double, std::string>;

/// Converts a value to the double that it represents.
static double to_double(const Value& value) {
    return std::visit(
        [](const auto& v) -> double {
            if constexpr (std::is_same_v<std::decay_t<decltype(v)>, std::string>) {
                std::string text = v;
                std::ranges::replace(text, ',', '.');
                return std::strtod(text.c_str(), nullptr);
            } else {
                return static_cast<double>(v);
            }
        },
        value);
}

/// Takes two values, each an integer, a double, or a string representing a
/// real number, and returns the larger one, unchanged and in its given type.
/// Returns std::nullopt if the values are equal.
///
/// Note: if a real number is represented as a string, the decimal separator
/// might be '.' or ','.
///
/// Examples:
///   compare_one(1, 2.5)      returns 2.5 (a double)
///   compare_one(1, "2,3")    returns "2,3" (a std::string)
///   compare_one("5,1", "6")  returns "6" (a std::string)
///   compare_one("1", 1)      returns std::nullopt
std::optional<Value> compare_one(const Value& a, const Value& b) {
    const double x = to_double(a);
    const double y = to_double(b);
    if (x == y) {
        return std::nullopt;
    }
    return x > y ? a : b;
}
