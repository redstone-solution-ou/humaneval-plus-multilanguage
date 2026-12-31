import Foundation

/// Evaluates whether the given number `n` can be written as the sum of exactly 4 positive even numbers.
///
/// Examples:
/// ```swift
/// isEqualToSumEven(4) == false
/// isEqualToSumEven(6) == false
/// isEqualToSumEven(8) == true
/// ```
func isEqualToSumEven(_ n: Int) -> Bool {
    return n >= 8 && n.isMultiple(of: 2)
}
