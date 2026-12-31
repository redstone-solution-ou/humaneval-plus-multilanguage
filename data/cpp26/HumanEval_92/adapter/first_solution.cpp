#include <cstdint>
#include <limits>
#include <stdexcept>
#include <variant>

// Returns true if a + b == c, without signed overflow.
static bool is_exact_sum(std::int64_t a, std::int64_t b, std::int64_t c) {
    using limits = std::numeric_limits<std::int64_t>;
    if (b > 0 && a > limits::max() - b) {
        return false;
    }
    if (b < 0 && a < limits::min() - b) {
        return false;
    }
    return a + b == c;
}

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
    const auto* a = std::get_if<std::int64_t>(&x);
    const auto* b = std::get_if<std::int64_t>(&y);
    const auto* c = std::get_if<std::int64_t>(&z);
    if (!a || !b || !c) {
        return false;
    }
    return is_exact_sum(*a, *b, *c) || is_exact_sum(*a, *c, *b) || is_exact_sum(*b, *c, *a);
}
