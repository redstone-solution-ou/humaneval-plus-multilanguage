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
    let (a, b) = parseFraction(x)
    let (c, d) = parseFraction(n)
    var numerators = [a, c]
    var denominators = [b, d]

    // Cancel the common factors instead of multiplying, so that nothing overflows.
    for i in numerators.indices {
        for j in denominators.indices {
            let divisor = greatestCommonDivisor(numerators[i], denominators[j])
            numerators[i] /= divisor
            denominators[j] /= divisor
        }
    }
    return denominators.allSatisfy { $0 == 1 }
}

private func parseFraction(_ text: String) -> (numerator: Int, denominator: Int) {
    let parts = text.split(separator: "/").compactMap { Int($0) }
    precondition(parts.count == 2, "invalid fraction: \(text)")
    return (parts[0], parts[1])
}

private func greatestCommonDivisor(_ a: Int, _ b: Int) -> Int {
    var (a, b) = (a, b)
    while b != 0 {
        (a, b) = (b, a % b)
    }
    return a
}
