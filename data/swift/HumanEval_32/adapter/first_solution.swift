import Foundation

/// Evaluates the polynomial with coefficients `xs` at the point `x`.
///
/// Returns `xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n`.
func poly(_ xs: [Double], _ x: Double) -> Double {
    var sum = 0.0
    for (i, coefficient) in xs.enumerated() {
        sum += coefficient * pow(x, Double(i))
    }
    return sum
}

/// Finds a zero of a polynomial, that is, a value `x` such that `poly(xs, x)` is 0.
///
/// Only one zero is returned, even if the polynomial has several.
///
/// ```swift
/// // f(x) = 1 + 2x
/// (findZero([1, 2]) * 100).rounded() / 100  // -0.5
///
/// // (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
/// (findZero([-6, 11, -6, 1]) * 100).rounded() / 100  // 1.0
/// ```
///
/// - Parameter xs: The coefficients of the polynomial, starting with the constant term.
///   The array has an even number of coefficients and its last coefficient
///   (the one of the highest power) is not zero, which guarantees that a zero exists.
/// - Returns: A value `x` at which the polynomial is zero, up to floating-point precision
///   (`abs(poly(xs, x)) <= 1e-4`).
func findZero(_ xs: [Double]) -> Double {
    // Widen the interval until the polynomial changes sign on it.
    var begin = -1.0
    var end = 1.0
    var beginValue = poly(xs, begin)
    var endValue = poly(xs, end)
    while beginValue * endValue > 0 {
        begin *= 2
        end *= 2
        beginValue = poly(xs, begin)
        endValue = poly(xs, end)
    }

    // Keep the point with the smallest residual seen so far.
    var best = begin
    var bestResidual = abs(beginValue)
    if abs(endValue) < bestResidual {
        best = end
        bestResidual = abs(endValue)
    }

    // Bisect until the interval cannot be split any further.
    while bestResidual > 0 {
        let middle = begin + (end - begin) / 2
        guard middle > begin && middle < end else { break }
        let value = poly(xs, middle)
        if abs(value) < bestResidual {
            best = middle
            bestResidual = abs(value)
        }
        if (value > 0) == (beginValue > 0) {
            begin = middle
        } else {
            end = middle
        }
    }
    return best
}
