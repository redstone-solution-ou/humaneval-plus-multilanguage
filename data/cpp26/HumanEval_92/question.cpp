#include <cstdint>
#include <stdexcept>
#include <variant>

/// Takes three numbers, each of which is either an integer (std::int64_t) or a
/// floating-point number (double).
///
/// Returns true if one of the numbers is equal to the sum of the other two, and
/// all the numbers are integers. Returns false in any other case.
///
/// A number counts as an integer only if it holds a std::int64_t: a double such
/// as 3.0 is not an integer. The arguments can be any std::int64_t values, and
/// the sums are the exact mathematical sums.
///
/// Examples:
///   any_int(5, 2, 7)        // returns true
///   any_int(3, 2, 2)        // returns false
///   any_int(3, -2, 1)       // returns true
///   any_int(3.6, -2.2, 2)   // returns false
bool any_int(std::variant<std::int64_t, double> x, std::variant<std::int64_t, double> y, std::variant<std::int64_t, double> z) {
    throw std::logic_error("not implemented");
}
