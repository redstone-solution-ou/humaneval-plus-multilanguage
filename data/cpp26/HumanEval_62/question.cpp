#include <cstddef>
#include <stdexcept>
#include <vector>

/// Returns the derivative of a polynomial.
///
/// `xs` holds the coefficients of the polynomial
/// xs[0] + xs[1] * x + xs[2] * x^2 + ...
/// The derivative is returned in the same form.
///
/// Examples:
///   derivative({3, 1, 2, 4, 5})  // returns {1, 4, 12, 20}
///   derivative({1, 2, 3})        // returns {2, 6}
std::vector<double> derivative(const std::vector<double>& xs) {
    throw std::logic_error("not implemented");
}
