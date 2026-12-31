import Foundation

/// Returns the sum of the decimal digits of `n`, written in binary.
///
/// Examples:
/// ```swift
/// solve(1000) // "1"     (the sum of the digits is 1)
/// solve(150)  // "110"   (the sum of the digits is 6)
/// solve(147)  // "1100"  (the sum of the digits is 12)
/// ```
///
/// - Parameter n: An integer, with `0 <= n <= 10000`.
/// - Returns: The binary representation of the sum of the decimal digits of `n`,
///   without a prefix or leading zeros (`"0"` if the sum is 0).
func solve(_ n: Int) -> String {
    var remaining = n
    var sum = 0
    while remaining > 0 {
        sum += remaining % 10
        remaining /= 10
    }
    return String(sum, radix: 2)
}
