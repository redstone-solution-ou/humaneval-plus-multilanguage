#include <cstdint>
#include <numeric>
#include <stdexcept>
#include <string>
#include <utility>

// Parses "<numerator>/<denominator>" and reduces the fraction to lowest terms.
static std::pair<std::int64_t, std::int64_t> parse_reduced(const std::string& text) {
    const std::size_t slash = text.find('/');
    if (slash == std::string::npos) {
        throw std::invalid_argument("invalid fraction: " + text);
    }
    const std::int64_t numerator = std::stoll(text.substr(0, slash));
    const std::int64_t denominator = std::stoll(text.substr(slash + 1));
    const std::int64_t divisor = std::gcd(numerator, denominator);
    return {numerator / divisor, denominator / divisor};
}

/// Determines whether the product of two fractions is a whole number.
///
/// Both `x` and `n` are string representations of a fraction in the format
/// "<numerator>/<denominator>", where both the numerator and the denominator
/// are positive whole numbers.
///
/// You can assume that `x` and `n` are valid fractions, and that neither has
/// zero as its denominator.
///
/// @param x the first fraction
/// @param n the second fraction
/// @return true if x * n evaluates to a whole number, false otherwise
///
/// Examples:
///   simplify("1/5", "5/1")   // returns true
///   simplify("1/6", "2/1")   // returns false
///   simplify("7/10", "10/2") // returns false
bool simplify(const std::string& x, const std::string& n) {
    const auto [a, b] = parse_reduced(x);
    const auto [c, d] = parse_reduced(n);
    // With a/b and c/d in lowest terms, b * d divides a * c exactly when
    // b divides c and d divides a. This avoids overflow in the products.
    return c % b == 0 && a % d == 0;
}
