import Foundation

/// Returns the largest number that divides `n` evenly and is smaller than `n`.
///
/// - Parameter n: An integer greater than 1.
/// - Returns: The largest divisor of `n` that is smaller than `n`.
///
/// Example:
/// ```swift
/// largestDivisor(15) // 5
/// ```
func largestDivisor(_ n: Int) -> Int {
    // The largest proper divisor is n divided by its smallest prime factor.
    var factor = 2
    while factor <= n / factor {
        if n % factor == 0 {
            return n / factor
        }
        factor += 1
    }
    return 1
}
