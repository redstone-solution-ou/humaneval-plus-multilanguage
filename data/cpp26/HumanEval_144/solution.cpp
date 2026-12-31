#include <cstdint>
#include <numeric>
#include <stdexcept>
#include <string>
#include <utility>

static std::pair<std::int64_t, std::int64_t> parse_fraction(const std::string& s) {
    const auto slash = s.find('/');
    if (slash == std::string::npos) {
        throw std::invalid_argument("invalid fraction: " + s);
    }
    return {std::stoll(s.substr(0, slash)), std::stoll(s.substr(slash + 1))};
}

static void cancel(std::int64_t& numerator, std::int64_t& denominator) {
    const std::int64_t g = std::gcd(numerator, denominator);
    numerator /= g;
    denominator /= g;
}

/// Simplifies the expression x * n.
///
/// Returns true if x * n evaluates to a whole number and false otherwise.
/// Both x and n are string representations of a fraction, in the format
/// <numerator>/<denominator>, where both the numerator and the denominator
/// are positive whole numbers.
///
/// You can assume that x and n are valid fractions, and that they do not have
/// zero as denominator. Each numerator and each denominator fits in a
/// std::int64_t, but their products may not.
///
/// Examples:
///   simplify("1/5", "5/1") == true
///   simplify("1/6", "2/1") == false
///   simplify("7/10", "10/2") == false
bool simplify(const std::string& x, const std::string& n) {
    auto [a, b] = parse_fraction(x);
    auto [c, d] = parse_fraction(n);
    // Cancel the common factors instead of multiplying, to avoid overflow.
    cancel(a, b);
    cancel(c, d);
    cancel(a, d);
    cancel(c, b);
    return b == 1 && d == 1;
}
