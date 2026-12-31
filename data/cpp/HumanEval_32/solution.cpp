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
    double best = 0.0;
    double best_residual = std::abs(poly(xs, 0.0));
    // Keeps the point with the smallest residual; a NaN residual never wins.
    auto consider = [&](double x, double fx) {
        if (std::abs(fx) < best_residual) {
            best = x;
            best_residual = std::abs(fx);
        }
    };

    // Newton's method from 0, which converges to a well-conditioned zero in
    // the usual case.
    std::vector<double> dxs;
    for (std::size_t i = 1; i < xs.size(); ++i) {
        dxs.push_back(xs[i] * static_cast<double>(i));
    }
    double x = 0.0;
    for (int iteration = 0; iteration < 1000; ++iteration) {
        const double fx = poly(xs, x);
        consider(x, fx);
        if (std::abs(fx) < 1e-9) {
            break;
        }
        const double dfx = poly(dxs, x);
        const double next = x - fx / dfx;
        if (!std::isfinite(next)) {
            break;
        }
        x = next;
    }
    if (best_residual < 1e-9) {
        return best;
    }

    // Fallback: bisect every sign change on a geometric grid that covers all
    // the real zeros (Cauchy bound), and keep the best point overall.
    double bound = 1.0;
    if (!xs.empty() && xs.back() != 0.0) {
        double ratio = 0.0;
        for (std::size_t i = 0; i + 1 < xs.size(); ++i) {
            ratio = std::max(ratio, std::abs(xs[i] / xs.back()));
        }
        bound = 1.0 + ratio;
    }
    if (!std::isfinite(bound)) {
        bound = 1e300;
    }
    std::vector<double> positive;
    const double step = std::pow(2.0, 0.125);
    for (double p = 1e-9; p < bound; p *= step) {
        positive.push_back(p);
    }
    positive.push_back(bound);
    std::vector<double> grid;
    for (std::size_t i = positive.size(); i-- > 0;) {
        grid.push_back(-positive[i]);
    }
    grid.push_back(0.0);
    for (double p : positive) {
        grid.push_back(p);
    }

    for (std::size_t i = 0; i + 1 < grid.size(); ++i) {
        double begin = grid[i];
        double end = grid[i + 1];
        double f_begin = poly(xs, begin);
        const double f_end = poly(xs, end);
        consider(begin, f_begin);
        consider(end, f_end);
        if (!((f_begin < 0.0 && f_end > 0.0) || (f_begin > 0.0 && f_end < 0.0))) {
            continue;
        }
        while (best_residual > 0.0) {
            const double center = begin + (end - begin) / 2.0;
            if (center <= begin || center >= end) {
                break;
            }
            const double f_center = poly(xs, center);
            consider(center, f_center);
            if ((f_center > 0.0) == (f_begin > 0.0)) {
                begin = center;
                f_begin = f_center;
            } else {
                end = center;
            }
        }
        if (best_residual < 1e-9) {
            break;
        }
    }
    return best;
}
