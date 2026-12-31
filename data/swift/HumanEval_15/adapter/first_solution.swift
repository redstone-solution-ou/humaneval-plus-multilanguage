import Foundation

/// Returns a string containing the space-delimited numbers from 0 through `n`, inclusive.
///
/// - Parameter n: The last number of the sequence. It is non-negative.
/// - Returns: The numbers `0...n` in increasing order, separated by single spaces.
///
/// Examples:
/// ```swift
/// stringSequence(0) // "0"
/// stringSequence(5) // "0 1 2 3 4 5"
/// ```
func stringSequence(_ n: Int) -> String {
    guard n >= 0 else { return "" }
    return (0...n).map { String($0) }.joined(separator: " ")
}
