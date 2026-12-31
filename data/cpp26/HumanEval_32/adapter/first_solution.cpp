#include <cmath>
#include <cstdint>
#include <numeric>
#include <ranges>
#include <stdexcept>
#include <vector>

/// Evaluates the polynomial with coefficients `xs` at the point `x`.
///
/// Returns xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n.
double poly(const std::vector<std::int64_t>& xs, double x) {
    double sum = 0.0;
    for (auto [i, coeff] : std::views::enumerate(xs)) {
        sum += static_cast<double>(coeff) * std::pow(x, static_cast<double>(i));
    }
    return sum;
}

/// Finds a zero of a polynomial.
///
/// `xs` holds the coefficients of the polynomial, from the constant term up.
/// Returns an `x` such that poly(xs, x) = 0 (up to a small numerical error).
/// Only one zero is returned, even if there are many.
///
/// Precondition: `xs` has an even number of coefficients and its last
/// coefficient (the one of the highest power) is not zero, which guarantees
/// that a solution exists.
///
/// Examples:
///   // f(x) = 1 + 2x
///   std::format("{:.2f}", find_zero({1, 2})) == "-0.50"
///   // (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
///   std::format("{:.2f}", find_zero({-6, 11, -6, 1})) == "1.00"
double find_zero(const std::vector<std::int64_t>& xs) {
    // Expand the interval until the polynomial changes sign on it.
    double lo = -1.0;
    double hi = 1.0;
    double f_lo = poly(xs, lo);
    double f_hi = poly(xs, hi);
    while ((f_lo > 0.0 && f_hi > 0.0) || (f_lo < 0.0 && f_hi < 0.0)) {
        lo *= 2.0;
        hi *= 2.0;
        f_lo = poly(xs, lo);
        f_hi = poly(xs, hi);
    }

    // Bisect down to adjacent doubles, and keep the point with the smallest
    // residual.
    double best = lo;
    double best_residual = std::abs(f_lo);
    if (std::abs(f_hi) < best_residual) {
        best = hi;
        best_residual = std::abs(f_hi);
    }
    while (best_residual > 0.0) {
        const double mid = std::midpoint(lo, hi);
        if (mid <= lo || mid >= hi) {
            break;
        }
        const double f_mid = poly(xs, mid);
        if (std::abs(f_mid) < best_residual) {
            best = mid;
            best_residual = std::abs(f_mid);
        }
        if ((f_mid > 0.0) == (f_lo > 0.0)) {
            lo = mid;
        } else {
            hi = mid;
        }
    }
    return best;
}
