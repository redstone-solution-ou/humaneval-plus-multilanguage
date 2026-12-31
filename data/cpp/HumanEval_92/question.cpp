#include <cstdint>
#include <stdexcept>
#include <variant>

/// A number that is either an integer or a floating-point value.
using Number = std::variant<std::int64_t, double>;

/// Takes 3 numbers.
///
/// Returns true if one of the numbers is equal to the sum of the other two,
/// and all numbers are integers. Returns false in any other case.
///
/// A number is an integer only if it holds a std::int64_t: a double is never
/// an integer here, even if its fractional part is zero (for example 3.0).
/// The sums are mathematical sums: the arguments can be any std::int64_t
/// values, including those for which the sum of two does not fit in 64 bits.
///
/// Examples:
///   any_int(5, 2, 7)        // returns true
///   any_int(3, 2, 2)        // returns false
///   any_int(3, -2, 1)       // returns true
///   any_int(3.6, -2.2, 2)   // returns false
bool any_int(const Number& x, const Number& y, const Number& z) {
    throw std::logic_error("not implemented");
}
