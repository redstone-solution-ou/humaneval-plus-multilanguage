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
/// Returns an `x` such that poly(xs, x) = 0 (numerically: |poly(xs, x)| must
/// be at most 1e-4). Returns only one zero, even if there are many.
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
    // Widen the interval until the polynomial changes sign on it.
    double begin = -1.0;
    double end = 1.0;
    double f_begin = poly(xs, begin);
    double f_end = poly(xs, end);
    while (f_begin * f_end > 0.0) {
        begin *= 2.0;
        end *= 2.0;
        f_begin = poly(xs, begin);
        f_end = poly(xs, end);
    }

    // Bisect down to adjacent doubles, and keep the point with the smallest
    // residual.
    double best = begin;
    double best_residual = std::abs(f_begin);
    if (std::abs(f_end) < best_residual) {
        best = end;
        best_residual = std::abs(f_end);
    }
    while (best_residual > 0.0) {
        const double center = (begin + end) / 2.0;
        if (center <= begin || center >= end) {
            break;
        }
        const double f_center = poly(xs, center);
        if (std::abs(f_center) < best_residual) {
            best = center;
            best_residual = std::abs(f_center);
        }
        if (f_center * f_begin > 0.0) {
            begin = center;
            f_begin = f_center;
        } else {
            end = center;
        }
    }
    return best;
}
