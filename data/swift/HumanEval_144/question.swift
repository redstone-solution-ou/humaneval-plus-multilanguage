import Foundation

/// Simplifies the expression `x * n` and reports whether it evaluates to a whole number.
///
/// Both `x` and `n` are string representations of a fraction, in the format
/// `<numerator>/<denominator>`, where both the numerator and the denominator are
/// positive whole numbers.
///
/// You can assume that `x` and `n` are valid fractions, and that neither has zero
/// as its denominator.
///
/// - Parameters:
///   - x: The first fraction.
///   - n: The second fraction.
/// - Returns: `true` if `x * n` evaluates to a whole number, and `false` otherwise.
///
/// Examples:
/// ```swift
/// simplify("1/5", "5/1")   // true
/// simplify("1/6", "2/1")   // false
/// simplify("7/10", "10/2") // false
/// ```
func simplify(_ x: String, _ n: String) -> Bool {
    fatalError("not implemented")
}
