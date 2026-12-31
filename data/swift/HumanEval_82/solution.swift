import Foundation

/// Returns whether the length of a string is a prime number.
///
/// The length of the string is its number of Unicode scalars
/// (`string.unicodeScalars.count`).
///
/// Examples:
/// ```swift
/// primeLength("Hello") == true
/// primeLength("abcdcba") == true
/// primeLength("kittens") == true
/// primeLength("orange") == false
/// ```
///
/// - Parameter string: The string to measure.
/// - Returns: `true` if the length of `string` is prime, `false` otherwise.
func primeLength(_ string: String) -> Bool {
    let length = string.unicodeScalars.count
    guard length >= 2 else { return false }
    var divisor = 2
    while divisor * divisor <= length {
        if length % divisor == 0 { return false }
        divisor += 1
    }
    return true
}
