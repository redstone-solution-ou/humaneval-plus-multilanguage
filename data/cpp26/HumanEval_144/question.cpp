#include <stdexcept>
#include <string>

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
    throw std::logic_error("not implemented");
}
