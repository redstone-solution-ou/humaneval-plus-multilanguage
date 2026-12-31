#include <cstddef>
#include <stdexcept>
#include <vector>

/// Computes the derivative of a polynomial.
///
/// `xs` holds the coefficients of the polynomial
/// xs[0] + xs[1] * x + xs[2] * x^2 + ...
///
/// Returns the coefficients of the derivative of this polynomial in the same
/// form. The result is empty if `xs` has fewer than two coefficients.
///
/// Examples:
///   derivative({3, 1, 2, 4, 5})  // returns {1, 4, 12, 20}
///   derivative({1, 2, 3})        // returns {2, 6}
std::vector<double> derivative(const std::vector<double>& xs) {
    std::vector<double> result;
    if (xs.size() < 2) {
        return result;
    }
    result.reserve(xs.size() - 1);
    for (std::size_t i = 1; i < xs.size(); ++i) {
        result.push_back(static_cast<double>(i) * xs[i]);
    }
    return result;
}
