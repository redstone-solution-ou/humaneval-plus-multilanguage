#include <stdexcept>
#include <string>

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
    throw std::logic_error("not implemented");
}
