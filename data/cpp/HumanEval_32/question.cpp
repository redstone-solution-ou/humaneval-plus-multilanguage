#include <algorithm>
#include <cmath>
#include <cstddef>
#include <stdexcept>
#include <vector>

/// Evaluates the polynomial with coefficients `xs` at the point `x`.
///
/// Returns xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n.
double poly(const std::vector<double>& xs, double x) {
    double sum = 0.0;
    for (std::size_t i = 0; i < xs.size(); ++i) {
        sum += xs[i] * std::pow(x, static_cast<double>(i));
    }
    return sum;
}

/// Finds a zero of a polynomial.
///
/// `xs` holds the coefficients of the polynomial, from the constant term up.
/// Returns an `x` such that poly(xs, x) = 0. Returns only one zero, even if
/// there are many.
///
/// `xs` always has an even number of coefficients, and its last coefficient
/// (the one of the highest power) is non-zero, which guarantees a solution.
///
/// Examples (rounded to 2 decimals):
///   find_zero({1, 2});           // f(x) = 1 + 2x
///   // returns -0.5
///   find_zero({-6, 11, -6, 1});  // (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
///   // returns 1.0
double find_zero(const std::vector<double>& xs) {
    throw std::logic_error("not implemented");
}
