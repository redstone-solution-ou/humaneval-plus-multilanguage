#include <cstdint>
#include <optional>
#include <stdexcept>
#include <string>
#include <variant>

/// An integer, a floating-point number, or a string representing a real number.
using Value = std::variant<std::int64_t, double, std::string>;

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
    throw std::logic_error("not implemented");
}
