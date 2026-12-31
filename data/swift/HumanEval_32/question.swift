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
/// - Returns: A value `x` at which the polynomial is zero.
func findZero(_ xs: [Double]) -> Double {
    fatalError("not implemented")
}
