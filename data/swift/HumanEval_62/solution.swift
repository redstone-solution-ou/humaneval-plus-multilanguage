import Foundation

/// Returns the derivative of a polynomial.
///
/// `coefficients` represents the coefficients of a polynomial:
/// `coefficients[0] + coefficients[1] * x + coefficients[2] * x^2 + ...`
///
/// The derivative is returned in the same form.
///
/// Examples:
/// ```swift
/// derivative([3, 1, 2, 4, 5]) // [1, 4, 12, 20]
/// derivative([1, 2, 3])       // [2, 6]
/// ```
func derivative(_ coefficients: [Double]) -> [Double] {
    return coefficients.enumerated().dropFirst().map { power, coefficient in
        Double(power) * coefficient
    }
}
