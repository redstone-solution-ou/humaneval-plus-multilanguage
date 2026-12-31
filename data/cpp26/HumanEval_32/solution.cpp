#include <algorithm>
#include <cmath>
#include <cstdint>
#include <numeric>
#include <ranges>
#include <span>
#include <stdexcept>
#include <tuple>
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

/// Evaluates a polynomial with real coefficients by the rule of Horner.
static double horner(std::span<const double> coeffs, double x) {
    double sum = 0.0;
    for (const double coeff : coeffs | std::views::reverse) {
        sum = sum * x + coeff;
    }
    return sum;
}

/// Returns the derivative of a polynomial.
static std::vector<double> derivative(std::span<const double> coeffs) {
    std::vector<double> result;
    for (auto [i, coeff] : std::views::enumerate(coeffs) | std::views::drop(1)) {
        result.push_back(static_cast<double>(i) * coeff);
    }
    return result;
}

/// Returns the real zeros of a polynomial, in increasing order. The polynomial
/// is monotonic between two consecutive critical points, so that a bisection
/// isolates each zero with a change of sign.
static std::vector<double> real_roots(std::vector<double> coeffs) {
    while (!coeffs.empty() && coeffs.back() == 0.0) {
        coeffs.pop_back();
    }
    if (coeffs.size() < 2) {
        return {};
    }
    if (coeffs.size() == 2) {
        return {-coeffs[0] / coeffs[1]};
    }

    // The bound of Cauchy: all the zeros are in [-bound, bound].
    double largest = 0.0;
    for (const double coeff : coeffs | std::views::take(coeffs.size() - 1)) {
        largest = std::max(largest, std::abs(coeff / coeffs.back()));
    }
    const double bound = 1.0 + largest;

    std::vector<double> points = real_roots(derivative(coeffs));
    points.push_back(-bound);
    points.push_back(bound);
    std::ranges::sort(points);

    std::vector<double> roots;
    for (const double point : points) {
        if (horner(coeffs, point) == 0.0) {
            roots.push_back(point);
        }
    }
    for (auto [left, right] : points | std::views::pairwise) {
        double lo = left;
        double hi = right;
        const double f_lo = horner(coeffs, lo);
        const double f_hi = horner(coeffs, hi);
        if (f_lo == 0.0 || f_hi == 0.0 || (f_lo > 0.0) == (f_hi > 0.0)) {
            continue;
        }
        while (true) {
            const double mid = std::midpoint(lo, hi);
            if (mid <= lo || mid >= hi) {
                break;
            }
            if ((horner(coeffs, mid) > 0.0) == (f_lo > 0.0)) {
                lo = mid;
            } else {
                hi = mid;
            }
        }
        roots.push_back(lo);
        roots.push_back(hi);
    }
    std::ranges::sort(roots);
    return roots;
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
    std::vector<double> coeffs;
    for (const std::int64_t value : xs) {
        coeffs.push_back(static_cast<double>(value));
    }

    // The candidates are the zeros with a change of sign, and the critical
    // points (a zero of even multiplicity is one of them). Keep the candidate
    // with the smallest residual, also among its neighbour doubles.
    std::vector<double> candidates = real_roots(coeffs);
    candidates.append_range(real_roots(derivative(coeffs)));

    double best = 0.0;
    double best_residual = std::abs(poly(xs, best));
    for (const double candidate : candidates) {
        double x = std::nextafter(std::nextafter(candidate, -HUGE_VAL), -HUGE_VAL);
        for (int step = 0; step < 5; ++step) {
            const double residual = std::abs(poly(xs, x));
            if (residual < best_residual) {
                best = x;
                best_residual = residual;
            }
            x = std::nextafter(x, HUGE_VAL);
        }
    }
    return best;
}
